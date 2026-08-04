import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  static const routeName = '/profile';

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  String? profileImageUrl;
  String username = "User";

  final cloudName = 'dka9k7gia';
  final uploadPreset = 'touristy';
  final int maxFileSize = 5 * 1024 * 1024; // 5MB
  final List<String> tripImages = [
    "https://i.pinimg.com/736x/02/59/69/0259699a168aea21ba838cd4873a1fdc.jpg",
    "https://i.pinimg.com/736x/dc/45/81/dc45815533448dc73a5df1b378ac76ed.jpg",
    "https://i.pinimg.com/736x/c8/36/7f/c8367f0112375d9e3a8e9f91bfa1d901.jpg",
    "https://i.pinimg.com/736x/13/0e/28/130e28cfa2a58a1dacc33d9f7c91a7a9.jpg",
    "https://i.pinimg.com/736x/9f/ed/1a/9fed1aaa87a81fccae5a6e188eb8c4b0.jpg",
    "https://i.pinimg.com/736x/88/89/f5/8889f5bf85ee778afb47d1cb1a1b2c38.jpg",
    "https://i.pinimg.com/736x/cb/bc/e6/cbbce685d15fb9ce6e504c33fbdd598b.jpg",
    "https://i.pinimg.com/736x/a4/cf/bd/a4cfbd0a23368a2b5e1e1c2894b5d8dc.jpg",
    "https://i.pinimg.com/736x/74/f7/5e/74f75eb6e231c942012bbdb6466dc861.jpg",
  ];
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadUserData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get();
    if (doc.exists) {
      setState(() {
        profileImageUrl = doc['profileImage'];
        username = doc['name'] ?? "User";
      });
    }
  }

  Future<void> _pickProfileImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );
    if (pickedFile == null) return;
    final file = File(pickedFile.path);
    if (await file.length() > maxFileSize) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Image too large (max 5MB)")),
      );
      return;
    }
    setState(() => _profileImage = file);
    await _uploadImage(file);
  }

  Future<void> _uploadImage(File file) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final uri = Uri.parse(
      'https://api.cloudinary.com/v1_1/$cloudName/auto/upload',
    );
    final request = http.MultipartRequest('POST', uri);
    request.fields['upload_preset'] = uploadPreset;
    request.fields['folder'] = 'journey_app/users/$uid/profile';
    request.files.add(await http.MultipartFile.fromPath('file', file.path));

    final response = await request.send();
    final respStr = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final data = json.decode(respStr);
      final url = data['secure_url'];
      await FirebaseFirestore.instance.collection('users').doc(uid).update({
        'profileImage': url,
      });
      setState(() => profileImageUrl = url);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Profile updated")));
    } else {
      print("Upload error: $respStr");
    }
  }

  Widget _buildStat(String label, int number) {
    return Column(
      children: [
        Text(
          number.toString(),
          style: const TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 56,
                            backgroundImage: _profileImage != null
                                ? FileImage(_profileImage!)
                                : (profileImageUrl != null
                                          ? NetworkImage(profileImageUrl!)
                                          : const AssetImage(
                                              'images/profile.jpg',
                                            ))
                                      as ImageProvider,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 4,
                          child: InkWell(
                            onTap: _pickProfileImage,
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                              padding: const EdgeInsets.all(6),
                              child: const Icon(
                                Icons.edit,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      username,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "🌍 Explore the world with me | Hotels & Trips",
                      style: TextStyle(
                        color: Color.fromARGB(255, 109, 108, 108),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text("Follow"),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: () {},
                          child: const Text("Message"),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStat("Posts", 12),
                        _buildStat("Bookings", 5),
                        _buildStat("Trips", 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(
                TabBar(
                  tabs: [
                    Tab(icon: Icon(Icons.video_collection)),
                    Tab(icon: Icon(Icons.book_online)),
                    Tab(icon: Icon(Icons.place)),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              // Reels
              GridView.builder(
                padding: const EdgeInsets.all(4),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                ),
                itemCount: 12,
                itemBuilder: (_, i) => Stack(
                  children: [
                    Image.network(
                      "https://picsum.photos/200?random=$i",
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                    const Positioned(
                      bottom: 5,
                      right: 5,
                      child: Icon(Icons.play_arrow, color: Colors.white),
                    ),
                  ],
                ),
              ),
              // Bookings
              ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: 5,
                itemBuilder: (_, i) => Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        tripImages[i],
                        width: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text("Hotel Booking #$i"),
                    subtitle: const Text("2 nights • Paid"),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                ),
              ),
              // Trips
              GridView.builder(
                padding: const EdgeInsets.all(4),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                ),
                itemCount: tripImages.length,
                itemBuilder: (_, i) => Image.network(
                  tripImages[i],
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  const _TabBarDelegate(this.tabBar);
  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => Container(color: Colors.white, child: tabBar);
  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) => false;
}
