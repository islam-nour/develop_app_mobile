import 'model/reel.dart';

List<Reel> reels = [
  // ================= 1 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
    username: "travel_world",
    profileImage: "https://i.pravatar.cc/150?img=1",
    audioName: "Summer Vibes",
    likesCount: 120,
    commentsCount: 3,
    sharesCount: 10,
    comments: [
      CommentModel(
        id: "1",
        username: "islem",
        userImage: "https://i.pravatar.cc/150?img=4",
        text: "Amazing video 🔥",
        replies: [],
      ),
      CommentModel(
        id: "2",
        username: "alex",
        userImage: "https://i.pravatar.cc/150?img=5",
        text: "Where is this place?",
        replies: [],
      ),
      CommentModel(
        id: "3",
        username: "sara",
        userImage: "https://i.pravatar.cc/150?img=6",
        text: "I want to go there 😍",
        replies: [],
      ),
    ],
    dis: "Enjoying the summer vibes at this beautiful beach! 🌊☀️ #TravelWorld",
  ),

  // ================= 2 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
    username: "nature_live",
    profileImage: "https://i.pravatar.cc/150?img=2",
    audioName: "Nature Sound",
    likesCount: 90,
    commentsCount: 2,
    sharesCount: 7,
    comments: [
      CommentModel(
        id: "4",
        username: "john",
        userImage: "https://i.pravatar.cc/150?img=7",
        text: "So peaceful 🌿",
        replies: [],
      ),
      CommentModel(
        id: "5",
        username: "maria",
        userImage: "https://i.pravatar.cc/150?img=8",
        text: "Nature is beautiful",
        replies: [],
      ),
    ],
    dis: "Embracing the tranquility of nature 🦋🍃 #NatureLive",
  ),

  // ================= 3 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
    username: "wildlife_zone",
    profileImage: "https://i.pravatar.cc/150?img=3",
    audioName: "Wild Energy",
    likesCount: 300,
    commentsCount: 2,
    sharesCount: 22,
    comments: [
      CommentModel(
        id: "6",
        username: "leo",
        userImage: "https://i.pravatar.cc/150?img=9",
        text: "Wow incredible!",
        replies: [],
      ),
      CommentModel(
        id: "7",
        username: "nina",
        userImage: "https://i.pravatar.cc/150?img=10",
        text: "I love wildlife 🦁",
        replies: [],
      ),
    ],
    dis: "Witnessing the raw energy of wildlife 🦁🌿",
  ),

  // ================= 4 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
    username: "city_life",
    profileImage: "https://i.pravatar.cc/150?img=11",
    audioName: "Urban Beat",
    likesCount: 55,
    commentsCount: 1,
    sharesCount: 4,
    comments: [
      CommentModel(
        id: "8",
        username: "adam",
        userImage: "https://i.pravatar.cc/150?img=12",
        text: "Nice vibes!",
        replies: [],
      ),
    ],
    dis: "Exploring the city at night 🌃",
  ),

  // ================= 5 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
    username: "foodie",
    profileImage: "https://i.pravatar.cc/150?img=13",
    audioName: "Cooking Time",
    likesCount: 210,
    commentsCount: 2,
    sharesCount: 15,
    comments: [
      CommentModel(
        id: "9",
        username: "lisa",
        userImage: "https://i.pravatar.cc/150?img=14",
        text: "Looks delicious 🤤",
        replies: [],
      ),
      CommentModel(
        id: "10",
        username: "mark",
        userImage: "https://i.pravatar.cc/150?img=15",
        text: "Recipe please!",
        replies: [],
      ),
    ],
    dis: "Cooking my favorite meal 🍕",
  ),

  // ================= 6 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
    username: "fitness_pro",
    profileImage: "https://i.pravatar.cc/150?img=16",
    audioName: "Workout Energy",
    likesCount: 400,
    commentsCount: 1,
    sharesCount: 30,
    comments: [
      CommentModel(
        id: "11",
        username: "sam",
        userImage: "https://i.pravatar.cc/150?img=17",
        text: "Motivation 💪",
        replies: [],
      ),
    ],
    dis: "Never skip workout day 💪🔥",
  ),

  // ================= 7 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
    username: "music_vibes",
    profileImage: "https://i.pravatar.cc/150?img=18",
    audioName: "Chill Beats",
    likesCount: 150,
    commentsCount: 1,
    sharesCount: 8,
    comments: [
      CommentModel(
        id: "12",
        username: "david",
        userImage: "https://i.pravatar.cc/150?img=19",
        text: "Love this sound 🎵",
        replies: [],
      ),
    ],
    dis: "Relaxing with some chill music 🎶",
  ),

  // ================= 8 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
    username: "tech_world",
    profileImage: "https://i.pravatar.cc/150?img=20",
    audioName: "Future Tech",
    likesCount: 500,
    commentsCount: 2,
    sharesCount: 40,
    comments: [
      CommentModel(
        id: "13",
        username: "omar",
        userImage: "https://i.pravatar.cc/150?img=21",
        text: "Technology is amazing 🤖",
        replies: [],
      ),
      CommentModel(
        id: "14",
        username: "zara",
        userImage: "https://i.pravatar.cc/150?img=22",
        text: "Future is here!",
        replies: [],
      ),
    ],
    dis: "Exploring the latest technology 🚀",
  ),

  // ================= 9 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
    username: "art_space",
    profileImage: "https://i.pravatar.cc/150?img=23",
    audioName: "Creative Flow",
    likesCount: 80,
    commentsCount: 1,
    sharesCount: 5,
    comments: [
      CommentModel(
        id: "15",
        username: "hana",
        userImage: "https://i.pravatar.cc/150?img=24",
        text: "So creative 🎨",
        replies: [],
      ),
    ],
    dis: "Expressing art through colors 🎨✨",
  ),

  // ================= 10 =================
  Reel(
    videoUrl:
        "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
    username: "travel_more",
    profileImage: "https://i.pravatar.cc/150?img=25",
    audioName: "Adventure",
    likesCount: 260,
    commentsCount: 1,
    sharesCount: 12,
    comments: [
      CommentModel(
        id: "16",
        username: "karim",
        userImage: "https://i.pravatar.cc/150?img=26",
        text: "I need vacation 🌍",
        replies: [],
      ),
    ],
    dis: "Adventure awaits 🌍✈️",
  ),
];
