import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Reels_data.dart';
import '../model/reel.dart';

class ReelItem extends StatefulWidget {
  final Reel reel;
  final bool isActive;

  const ReelItem({super.key, required this.reel, required this.isActive});

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> with TickerProviderStateMixin {
  late VideoPlayerController _controller;

  bool isMuted = false;
  bool showMuteIcon = false;
  bool isExpanded = false;
  late AnimationController _heartController;
  late Animation<double> _heartAnimation;
  bool _showHeart = false;

  /// ================= INIT =================
  @override
  void initState() {
    super.initState();

    _controller =
        VideoPlayerController.networkUrl(Uri.parse(widget.reel.videoUrl))
          ..initialize().then((_) {
            setState(() {});
            _controller.setLooping(true);
            _controller.play();
          });

    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _heartAnimation = Tween<double>(begin: 0.7, end: 1.4).animate(
      CurvedAnimation(parent: _heartController, curve: Curves.elasticOut),
    );

    _heartAnimation = Tween<double>(begin: 0.7, end: 1.4).animate(
      CurvedAnimation(parent: _heartController, curve: Curves.elasticOut),
    );

    _loadComments();
    _loadLikes();
  }

  /// ================= DISPOSE =================
  @override
  void dispose() {
    _controller.dispose();
    _heartController.dispose();
    super.dispose();
  }

  /// ================= MUTE =================
  void _toggleMute() {
    setState(() {
      isMuted = !isMuted;
      _controller.setVolume(isMuted ? 0 : 1);
      showMuteIcon = true;
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() => showMuteIcon = false);
      }
    });
  }

  /// ================= PAUSE / PLAY =================
  void _onLongPress() {
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
  }

  void _onDoubleTap() {
    if (!widget.reel.isLiked) _toggleLike();

    setState(() => _showHeart = true);
    _heartController.forward(from: 0);

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _showHeart = false);
    });
  }

  /// ================= SAVE COMMENTS =================
  Future<void> _saveComments() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data = reels
        .map((r) => jsonEncode(r.comments.map((c) => c.toJson()).toList()))
        .toList();

    await prefs.setStringList('all_comments', data);
  }

  /// ================= LOAD COMMENTS =================
  Future<void> _loadComments() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('all_comments');

    if (saved != null) {
      int index = reels.indexOf(widget.reel);
      if (index < saved.length) {
        List decoded = jsonDecode(saved[index]);
        setState(() {
          widget.reel.comments = decoded
              .map((c) => CommentModel.fromJson(c))
              .toList();
        });
      }
    }
  }

  /// ================= SAVE Likes =================
  Future<void> _saveLikes() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> likesData = reels.map((r) {
      return jsonEncode({"likesCount": r.likesCount, "isLiked": r.isLiked});
    }).toList();

    await prefs.setStringList("all_likes", likesData);
  }

  Future<void> _loadLikes() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList("all_likes");

    if (saved != null) {
      int index = reels.indexOf(widget.reel);
      if (index < saved.length) {
        final decoded = jsonDecode(saved[index]);
        setState(() {
          widget.reel.likesCount = decoded["likesCount"];
          widget.reel.isLiked = decoded["isLiked"];
        });
      }
    }
  }

  void _toggleLike() {
    setState(() {
      widget.reel.isLiked = !widget.reel.isLiked;
      widget.reel.likesCount += widget.reel.isLiked ? 1 : -1;
    });

    _saveLikes();
  }

  void _shareVideo() {
    Share.share(
      "Check out this video by ${widget.reel.username}\n${widget.reel.videoUrl}",
    );

    setState(() {
      widget.reel.sharesCount++;
    });
  }

  /// ================= OPEN COMMENTS =================
  void _openComments() {
    TextEditingController controller = TextEditingController();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      isScrollControlled: true,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SizedBox(
              height: 600,
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  const Text(
                    "Comments",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  const Divider(color: Colors.white24),

                  /// LIST
                  Expanded(
                    child: ListView.builder(
                      itemCount: widget.reel.comments.length,
                      itemBuilder: (context, index) {
                        final comment = widget.reel.comments[index];

                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(comment.userImage),
                          ),
                          title: Text(
                            comment.username,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            comment.text,
                            style: const TextStyle(color: Colors.white70),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                widget.reel.comments.removeAt(index);
                              });
                              _saveComments();
                            },
                          ),
                        );
                      },
                    ),
                  ),

                  /// INPUT
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey[900], // خلفية داكنة
                      borderRadius: BorderRadius.circular(30), // دائري
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 18,
                          backgroundImage: NetworkImage(
                            "https://i.pravatar.cc/150?img=4",
                          ), // صورة المستخدم
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: controller,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: InputDecoration(
                              hintText: "Add a comment...",
                              hintStyle: TextStyle(
                                color: Colors.white54,
                                fontWeight: FontWeight.bold,
                              ),
                              border: InputBorder.none, // إزالة الحد الافتراضي
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            if (controller.text.isEmpty) return;

                            setModalState(() {
                              widget.reel.comments.add(
                                CommentModel(
                                  id: DateTime.now().toString(),
                                  username: "islem",
                                  userImage: "https://i.pravatar.cc/150?img=4",
                                  text: controller.text,
                                  replies: [],
                                ),
                              );
                            });

                            _saveComments();
                            controller.clear();
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.blueAccent, // لون زر الإرسال
                            ),
                            child: const Icon(
                              Icons.send,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleMute,
      onLongPress: _onLongPress,
      onDoubleTap: _onDoubleTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          /// VIDEO
          _controller.value.isInitialized
              ? FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _controller.value.size.width,
                    height: _controller.value.size.height,
                    child: VideoPlayer(_controller),
                  ),
                )
              : const Center(child: CircularProgressIndicator()),
          if (_showHeart)
            Center(
              child: ScaleTransition(
                scale: _heartAnimation,
                child: const Icon(Icons.favorite, color: Colors.red, size: 120),
              ),
            ),

          /// MUTE ICON
          if (showMuteIcon)
            Center(
              child: Icon(
                isMuted ? Icons.volume_off : Icons.volume_up,
                color: Colors.white,
                size: 100,
              ),
            ),

          Positioned(
            left: 16,
            bottom: 80,
            child: Column(
              children: [
                /// LIKE
                GestureDetector(
                  onTap: _toggleLike,
                  child: Column(
                    children: [
                      Icon(
                        Icons.favorite,
                        color: widget.reel.isLiked ? Colors.red : Colors.white,
                        size: 32,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.reel.likesCount.toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                /// COMMENT
                GestureDetector(
                  onTap: _openComments,
                  child: Column(
                    children: [
                      const Icon(Icons.comment, color: Colors.white, size: 30),
                      const SizedBox(height: 4),
                      Text(
                        widget.reel.comments.length.toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                /// SHARE
                GestureDetector(
                  onTap: _shareVideo,
                  child: Column(
                    children: [
                      const Icon(Icons.send, color: Colors.white, size: 30),
                      const SizedBox(height: 4),
                      Text(
                        widget.reel.sharesCount.toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// PROFILE + DESCRIPTION
          Positioned(
            right: 16,
            bottom: 60,
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.65,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        widget.reel.username,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 10),
                      CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage(widget.reel.profileImage),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    },
                    child: Text(
                      widget.reel.dis,
                      maxLines: isExpanded ? null : 2,
                      overflow: isExpanded
                          ? TextOverflow.visible
                          : TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// AUDIO
          Positioned(
            left: 16,
            bottom: 16,
            child: Row(
              children: [
                const Icon(Icons.music_note, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  widget.reel.audioName,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
