import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:journey_app/screen/CallPage.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:just_audio/just_audio.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Helpers
// ─────────────────────────────────────────────────────────────────────────────

String _formatTime(Timestamp? ts) {
  if (ts == null) return '';
  final date = ts.toDate();
  final now = DateTime.now();
  final diff = now.difference(date);

  if (diff.inDays == 0) {
    return '${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  } else if (diff.inDays == 1) {
    return 'Yesterday';
  } else if (diff.inDays < 7) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  } else {
    return '${date.day}/${date.month}/${date.year.toString().substring(2)}';
  }
}

String _lastMessagePreview(Map<String, dynamic> msg) {
  switch (msg['type']) {
    case 'image':
      return '📷 Photo';
    case 'audio':
      return '🎤 Voice message';
    default:
      return msg['text'] ?? '';
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ChatScreen
// ─────────────────────────────────────────────────────────────────────────────

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final String cloudName = 'dka9k7gia';
  final String uploadPreset = 'touristy';

  // ── Incoming call listener ────────────────────────────────────────────────

  void _listenForCalls() {
    final currentEmail = FirebaseAuth.instance.currentUser?.email;
    FirebaseFirestore.instance
        .collection('calls')
        .where('receiver', isEqualTo: currentEmail)
        .where('status', isEqualTo: 'calling')
        .snapshots()
        .listen((snapshot) {
          if (snapshot.docs.isNotEmpty) {
            final call = snapshot.docs.first;
            _showIncomingCall(call.id, call.data());
          }
        });
  }

  void _showIncomingCall(String callId, Map<String, dynamic> data) {
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            const Text('Incoming Call'),
          ],
        ),
        content: Text('${data['callerName'] ?? 'Someone'} is calling...'),
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.call_end, color: Colors.red),
            label: const Text('Decline', style: TextStyle(color: Colors.red)),
            onPressed: () async {
              try {
                await FirebaseFirestore.instance
                    .collection('calls')
                    .doc(callId)
                    .set({'status': 'rejected'}, SetOptions(merge: true));
              } catch (e) {
                debugPrint('Reject call error: $e');
              }
              if (mounted) Navigator.of(context, rootNavigator: true).pop();
            },
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.call),
            label: const Text('Accept'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () async {
              try {
                await FirebaseFirestore.instance
                    .collection('calls')
                    .doc(callId)
                    .set({'status': 'accepted'}, SetOptions(merge: true));
              } catch (e) {
                debugPrint('Accept call error: $e');
              }
              if (mounted) Navigator.of(context, rootNavigator: true).pop();
              if (mounted) {
                Navigator.of(context, rootNavigator: true).push(
                  MaterialPageRoute(
                    builder: (_) => CallPage(
                      callId: callId,
                      channelName: data['channelId'] ?? '',
                      isVideo: data['type'] == 'video',
                      username: data['callerName'] ?? 'User',
                      profileUrl: data['callerProfile'] ?? '',
                      userId: DateTime.now().millisecondsSinceEpoch % 100000,
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  // ── Lifecycle ─────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _listenForCalls();
    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text.toLowerCase());
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  // ── Navigation ────────────────────────────────────────────────────────────

  void _openChat(String userEmail, String username, String profileUrl) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ChatDetailPage(
          userEmail: userEmail,
          username: username,
          profileUrl: profileUrl,
          cloudName: cloudName,
          uploadPreset: uploadPreset,
        ),
      ),
    );
  }

  // ── Widgets ───────────────────────────────────────────────────────────────

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search conversations...',
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey, size: 18),
                  onPressed: () => _searchController.clear(),
                )
              : null,
          filled: true,
          fillColor: Colors.grey[100],
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 0,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildUserAvatar(
    String username,
    String profileUrl,
    String email,
    bool isOnline,
  ) {
    return InkWell(
      onTap: () => _openChat(email, username, profileUrl),
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: profileUrl.isNotEmpty
                    ? NetworkImage(profileUrl)
                    : const AssetImage('images/profile.jpg') as ImageProvider,
              ),
              if (isOnline)
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: 65,
            child: Text(
              username,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _userStoryBar() {
    final currentEmail = FirebaseAuth.instance.currentUser?.email ?? '';
    return SizedBox(
      height: 108,
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            );
          final users = snapshot.data!.docs
              .map((d) => d.data() as Map<String, dynamic>)
              .where((d) => (d['email'] ?? '') != currentEmail)
              .toList();

          if (users.isEmpty) return const SizedBox();

          return ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: users.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (_, i) {
              final d = users[i];
              return _buildUserAvatar(
                d['name'] ?? 'User',
                d['profileImage'] ?? '',
                d['email'] ?? '',
                d['isOnline'] ?? false,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildChatList() {
    final currentEmail = FirebaseAuth.instance.currentUser?.email ?? '';

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, usersSnap) {
        if (!usersSnap.hasData)
          return const Center(child: CircularProgressIndicator());

        final users = usersSnap.data!.docs
            .map((d) => d.data() as Map<String, dynamic>)
            .where((d) => (d['email'] ?? '') != currentEmail)
            .where(
              (d) =>
                  _searchQuery.isEmpty ||
                  (d['name'] ?? '').toLowerCase().contains(_searchQuery),
            )
            .toList();

        if (users.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.search_off, size: 56, color: Colors.grey[300]),
                const SizedBox(height: 12),
                Text(
                  _searchQuery.isEmpty
                      ? 'No conversations yet'
                      : 'No results for "$_searchQuery"',
                  style: TextStyle(color: Colors.grey[400], fontSize: 15),
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          itemCount: users.length,
          separatorBuilder: (_, __) =>
              const Divider(height: 1, indent: 80, endIndent: 16),
          itemBuilder: (_, i) {
            final d = users[i];
            final username = d['name'] ?? 'User';
            final profileUrl = d['profileImage'] ?? '';
            final email = d['email'] ?? '';
            final isOnline = d['isOnline'] ?? false;

            return StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('messages')
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, msgSnap) {
                String lastMessage = '';
                String time = '';
                int unread = 0;

                if (msgSnap.hasData) {
                  final msgs = msgSnap.data!.docs
                      .map((e) => e.data() as Map<String, dynamic>)
                      .where(
                        (msg) =>
                            (msg['sender'] == currentEmail &&
                                msg['receiver'] == email) ||
                            (msg['sender'] == email &&
                                msg['receiver'] == currentEmail),
                      )
                      .toList();

                  if (msgs.isNotEmpty) {
                    lastMessage = _lastMessagePreview(msgs.first);
                    time = _formatTime(msgs.first['timestamp'] as Timestamp?);
                    unread = msgs
                        .where(
                          (m) =>
                              m['sender'] == email &&
                              m['receiver'] == currentEmail &&
                              m['read'] != true,
                        )
                        .length;
                  }
                }

                return InkWell(
                  onTap: () => _openChat(email, username, profileUrl),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        // Avatar + online dot
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 27,
                              backgroundImage: profileUrl.isNotEmpty
                                  ? NetworkImage(profileUrl)
                                  : const AssetImage('images/profile.jpg')
                                        as ImageProvider,
                            ),
                            if (isOnline)
                              Positioned(
                                bottom: 1,
                                right: 1,
                                child: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),

                        const SizedBox(width: 14),

                        // Name + last message
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                username,
                                style: TextStyle(
                                  fontWeight: unread > 0
                                      ? FontWeight.bold
                                      : FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                lastMessage.isEmpty
                                    ? 'Tap to start chatting'
                                    : lastMessage,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: unread > 0
                                      ? Colors.black87
                                      : Colors.grey[500],
                                  fontSize: 13,
                                  fontWeight: unread > 0
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),

                        // Time + unread badge
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              time,
                              style: TextStyle(
                                fontSize: 12,
                                color: unread > 0
                                    ? Theme.of(context).colorScheme.primary
                                    : Colors.grey[400],
                                fontWeight: unread > 0
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            if (unread > 0) ...[
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primary,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  unread > 99 ? '99+' : '$unread',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Messages',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.black),
            onPressed: () {},
            tooltip: 'New Chat',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Theme.of(context).colorScheme.primary,
          indicatorWeight: 3,
          labelColor: Theme.of(context).colorScheme.primary,
          unselectedLabelColor: Colors.grey,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
          tabs: const [
            Tab(text: 'Chats'),
            Tab(text: 'Groups'),
            Tab(text: 'Calls'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ── Chats Tab ──────────────────────────────────────────────────
          Column(
            children: [
              _buildSearchBar(),
              if (_searchQuery.isEmpty) ...[
                _userStoryBar(),
                const Divider(height: 1),
              ],
              Expanded(child: _buildChatList()),
            ],
          ),

          // ── Groups Tab ─────────────────────────────────────────────────
          Column(
            children: [
              _userStoryBar(),
              const Divider(height: 1),
              const Expanded(
                child: Center(
                  child: Text(
                    'Groups coming soon',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),

          // ── Calls Tab ──────────────────────────────────────────────────
          Column(
            children: [
              _userStoryBar(),
              const Divider(height: 1),
              const Expanded(
                child: Center(
                  child: Text(
                    'Calls log coming soon',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ChatDetailPage
// ─────────────────────────────────────────────────────────────────────────────

class ChatDetailPage extends StatefulWidget {
  final String userEmail;
  final String username;
  final String profileUrl;
  final String cloudName;
  final String uploadPreset;

  const ChatDetailPage({
    super.key,
    required this.userEmail,
    required this.username,
    required this.profileUrl,
    required this.cloudName,
    required this.uploadPreset,
  });

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  final TextEditingController _messageController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();

  late final String currentUser;
  late final int numericUid;
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    final authUser = FirebaseAuth.instance.currentUser;
    if (authUser == null) {
      Navigator.pop(context);
      return;
    }
    currentUser = authUser.email!;
    numericUid = authUser.uid.hashCode;
    _markMessagesRead();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _player.dispose();
    super.dispose();
  }

  // ── Firestore helpers ─────────────────────────────────────────────────────

  Future<void> _markMessagesRead() async {
    final snap = await FirebaseFirestore.instance
        .collection('messages')
        .where('sender', isEqualTo: widget.userEmail)
        .where('receiver', isEqualTo: currentUser)
        .where('read', isEqualTo: false)
        .get();
    for (final doc in snap.docs) {
      doc.reference.update({'read': true});
    }
  }

  void _sendMessage({String? text, String type = 'text'}) async {
    final content = text?.trim() ?? '';
    if (content.isEmpty) return;
    await FirebaseFirestore.instance.collection('messages').add({
      'text': content,
      'type': type,
      'sender': currentUser,
      'receiver': widget.userEmail,
      'timestamp': FieldValue.serverTimestamp(),
      'read': false,
    });
    _messageController.clear();
  }

  // ── Media ─────────────────────────────────────────────────────────────────

  Future<String?> _uploadToCloudinary(File file) async {
    try {
      final url = Uri.parse(
        'https://api.cloudinary.com/v1_1/${widget.cloudName}/auto/upload',
      );
      final req = http.MultipartRequest('POST', url)
        ..fields['upload_preset'] = widget.uploadPreset
        ..files.add(await http.MultipartFile.fromPath('file', file.path));
      final res = await req.send();
      final body = await res.stream.bytesToString();
      return jsonDecode(body)['secure_url'];
    } catch (e) {
      debugPrint('Upload error: $e');
      return null;
    }
  }

  Future<void> _sendImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    final url = await _uploadToCloudinary(File(picked.path));
    if (url != null) _sendMessage(text: url, type: 'image');
  }

  Future<void> _startRecording() async {
    if (!await _recorder.hasPermission()) return;
    final dir = await getTemporaryDirectory();
    final path =
        '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _recorder.start(const RecordConfig(), path: path);
    setState(() => _isRecording = true);
  }

  Future<void> _stopRecording() async {
    final path = await _recorder.stop();
    setState(() => _isRecording = false);
    if (path == null) return;
    final url = await _uploadToCloudinary(File(path));
    if (url != null) _sendMessage(text: url, type: 'audio');
  }

  Future<void> _playAudio(String url) async {
    try {
      await _player.stop();
      await _player.setUrl(url);
      await _player.play();
    } catch (e) {
      debugPrint('Audio error: $e');
    }
  }

  // ── Call ──────────────────────────────────────────────────────────────────

  void _startCall(bool isVideo) async {
    final callId = FirebaseFirestore.instance.collection('calls').doc().id;
    final myName =
        FirebaseAuth.instance.currentUser?.displayName ?? currentUser;

    await FirebaseFirestore.instance.collection('calls').doc(callId).set({
      'caller': currentUser,
      'callerName': myName,
      'receiver': widget.userEmail,
      'channelId': currentUser + widget.userEmail,
      'type': isVideo ? 'video' : 'audio',
      'status': 'calling',
      'timestamp': FieldValue.serverTimestamp(),
    });

    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CallPage(
          callId: callId,
          channelName: callId,
          isVideo: isVideo,
          username: widget.username,
          profileUrl: widget.profileUrl,
          userId: numericUid,
        ),
      ),
    );
  }

  // ── Message bubble ────────────────────────────────────────────────────────

  Widget _buildBubble(Map<String, dynamic> msg) {
    final text = msg['text'] ?? '';
    final type = msg['type'] ?? 'text';
    final isMe = msg['sender'] == currentUser;
    final ts = msg['timestamp'] as Timestamp?;
    final time = _formatTime(ts);

    final bubbleColor = isMe
        ? Theme.of(context).colorScheme.primary
        : Colors.grey[100]!;
    final textColor = isMe ? Colors.white : Colors.black87;

    Widget content;

    if (type == 'image') {
      content = ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.network(
          text,
          width: 200,
          height: 200,
          fit: BoxFit.cover,
          loadingBuilder: (_, child, prog) => prog == null
              ? child
              : const SizedBox(
                  width: 200,
                  height: 200,
                  child: Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
        ),
      );
    } else if (type == 'audio') {
      content = GestureDetector(
        onTap: () => _playAudio(text),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: bubbleColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.play_circle_filled,
                color: isMe ? Colors.white : Colors.grey[700],
                size: 28,
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Voice message',
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    'Tap to play',
                    style: TextStyle(
                      color: isMe ? Colors.white70 : Colors.grey[500],
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    } else {
      content = Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(isMe ? 18 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 18),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(text, style: TextStyle(color: textColor, fontSize: 15)),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      child: Column(
        crossAxisAlignment: isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          content,
          const SizedBox(height: 2),
          Text(time, style: TextStyle(color: Colors.grey[400], fontSize: 10)),
        ],
      ),
    );
  }

  // ── Input bar ─────────────────────────────────────────────────────────────

  Widget _buildInputBar() {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 6, 12, 8),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            // 🎤 Mic
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: _isRecording
                    ? Colors.red.withOpacity(0.15)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(
                  _isRecording ? Icons.stop_circle : Icons.mic_none,
                  color: _isRecording ? Colors.red : Colors.grey[600],
                  size: 26,
                ),
                onPressed: _isRecording ? _stopRecording : _startRecording,
              ),
            ),

            // 📝 Text
            Expanded(
              child: TextField(
                controller: _messageController,
                maxLines: null,
                decoration: InputDecoration(
                  hintText: _isRecording ? 'Recording...' : 'Message...',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  border: InputBorder.none,
                ),
              ),
            ),

            // 🖼️ Image
            IconButton(
              icon: Icon(
                Icons.image_outlined,
                color: Colors.grey[600],
                size: 26,
              ),
              onPressed: _sendImage,
            ),

            // 📤 Send
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 20,
                ),
                onPressed: () => _sendMessage(text: _messageController.text),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final chatStream = FirebaseFirestore.instance
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.black),
        titleSpacing: 0,
        title: InkWell(
          onTap: () {}, // open profile
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: widget.profileUrl.isNotEmpty
                    ? NetworkImage(widget.profileUrl)
                    : const AssetImage('images/profile.jpg') as ImageProvider,
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.username,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const Text(
                    'Online',
                    style: TextStyle(fontSize: 12, color: Colors.green),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call_outlined),
            onPressed: () => _startCall(false),
          ),
          IconButton(
            icon: const Icon(Icons.videocam_outlined),
            onPressed: () => _startCall(true),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            onSelected: (v) {},
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'profile', child: Text('View Profile')),
              PopupMenuItem(value: 'mute', child: Text('Mute Notifications')),
              PopupMenuItem(value: 'block', child: Text('Block')),
              PopupMenuItem(value: 'report', child: Text('Report')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: chatStream,
              builder: (context, snap) {
                if (!snap.hasData)
                  return const Center(child: CircularProgressIndicator());

                final msgs = snap.data!.docs
                    .map((e) => e.data() as Map<String, dynamic>)
                    .where(
                      (m) =>
                          (m['sender'] == currentUser &&
                              m['receiver'] == widget.userEmail) ||
                          (m['sender'] == widget.userEmail &&
                              m['receiver'] == currentUser),
                    )
                    .toList();

                if (msgs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundImage: widget.profileUrl.isNotEmpty
                              ? NetworkImage(widget.profileUrl)
                              : const AssetImage('images/profile.jpg')
                                    as ImageProvider,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          widget.username,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Say hi 👋',
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: msgs.length,
                  itemBuilder: (_, i) => _buildBubble(msgs[i]),
                );
              },
            ),
          ),

          // Input
          _buildInputBar(),
        ],
      ),
    );
  }
}
