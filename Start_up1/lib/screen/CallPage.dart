import 'dart:async';
import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:permission_handler/permission_handler.dart';

class CallPage extends StatefulWidget {
  final String callId;
  final String channelName;
  final bool isVideo;
  final String username;
  final String profileUrl;
  final int userId;

  const CallPage({
    super.key,
    required this.callId,
    required this.channelName,
    required this.isVideo,
    required this.username,
    required this.profileUrl,
    required this.userId,
  });

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  RtcEngine? _engine;
  bool isInitialized = false;
  int? remoteUid;

  final String appId = "8c17be957f7e4bae9575b389a4fdcf4b";

  StreamSubscription? callSubscription;

  @override
  void initState() {
    super.initState();
    initAgora();
    listenCallStatus();
  }

  Future<void> initAgora() async {
    final mic = await Permission.microphone.request();
    final cam = await Permission.camera.request();

    if (!mic.isGranted) return;
    if (widget.isVideo && !cam.isGranted) return;

    _engine = createAgoraRtcEngine();

    await _engine!.initialize(
      const RtcEngineContext(appId: "8c17be957f7e4bae9575b389a4fdcf4b"),
    );

    await _engine!.enableAudio();

    if (widget.isVideo) {
      await _engine!.enableVideo();
    }

    _engine!.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (_, __) {
          print("Joined channel");
        },
        onUserJoined: (_, uid, __) {
          setState(() => remoteUid = uid);
        },
        onUserOffline: (_, __, ___) {
          setState(() => remoteUid = null);
        },
      ),
    );

    await _engine!.setChannelProfile(
      ChannelProfileType.channelProfileCommunication,
    );

    await _engine!.setClientRole(role: ClientRoleType.clientRoleBroadcaster);

    await _engine!.joinChannel(
      token: "", // ✅ مهم
      channelId: widget.channelName, // يجب أن يكون نفسه للطرفين
      uid: 0,
      options: const ChannelMediaOptions(
        autoSubscribeAudio: true,
        autoSubscribeVideo: true,
        publishCameraTrack: true,
        publishMicrophoneTrack: true,
      ),
    );

    setState(() => isInitialized = true);
  }

  void listenCallStatus() {
    callSubscription = FirebaseFirestore.instance
        .collection('calls')
        .doc(widget.callId)
        .snapshots()
        .listen((doc) {
          if (!doc.exists) return;

          final data = doc.data();
          if (data == null) return;

          final status = data['status'];

          if (status == "ended" || status == "rejected") {
            endCall();
          }
        });
  }

  Future<void> endCall() async {
    try {
      await _engine?.leaveChannel();
      await _engine?.release();
    } catch (_) {}

    try {
      await FirebaseFirestore.instance
          .collection('calls')
          .doc(widget.callId)
          .update({'status': 'ended'});
    } catch (_) {}

    if (mounted) Navigator.pop(context);
  }

  @override
  void dispose() {
    callSubscription?.cancel();
    _engine?.leaveChannel();
    _engine?.release();
    super.dispose();
  }

  Widget _buildVideo() {
    if (!widget.isVideo) {
      return const Center(
        child: Icon(Icons.call, size: 100, color: Colors.green),
      );
    }

    if (_engine == null) return const SizedBox();

    return Stack(
      children: [
        remoteUid != null
            ? AgoraVideoView(
                controller: VideoViewController.remote(
                  rtcEngine: _engine!,
                  canvas: VideoCanvas(uid: remoteUid),
                  connection: RtcConnection(channelId: widget.channelName),
                ),
              )
            : const Center(
                child: Text(
                  "Waiting for user...",
                  style: TextStyle(color: Colors.white),
                ),
              ),

        Positioned(
          top: 50,
          right: 20,
          width: 100,
          height: 150,
          child: AgoraVideoView(
            controller: VideoViewController(
              rtcEngine: _engine!,
              canvas: VideoCanvas(uid: widget.userId),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: isInitialized
          ? Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(height: 60),

                Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: widget.profileUrl.isNotEmpty
                          ? NetworkImage(widget.profileUrl)
                          : const AssetImage('images/profile.jpg')
                                as ImageProvider,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.username,
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ],
                ),

                Expanded(child: _buildVideo()),

                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.red,
                    child: IconButton(
                      icon: const Icon(Icons.call_end, color: Colors.white),
                      onPressed: endCall,
                    ),
                  ),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
