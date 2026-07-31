class Product {
  final int id, price;
  final String title, subTitle, description, image;

  Product({
    this.id = 0,
    this.price = 0,
    this.title = "",
    this.subTitle = "",
    this.description = "",
    this.image = "",
  });
}

// list of products
List<Product> products = [
  Product(
    id: 1,
    price: 1500,
    title: "Wireless Headphones",
    subTitle: "High quality sound",
    image: "images/airpod.png",
    description:
        "Experience clear, balanced audio with powerful bass. These wireless headphones provide stable connectivity, long battery life, and a comfortable fit for daily use.",
  ),
  Product(
    id: 2,
    price: 49990,
    title: "Mobile Phone",
    subTitle: "Now the phone has power",
    image: "images/mobile.png",
    description:
        "A powerful smartphone designed for speed and performance. Enjoy a stunning display, advanced camera system, and long-lasting battery for all your daily needs.",
  ),
  Product(
    id: 3,
    price: 15000,
    title: "3D Glasses",
    subTitle: "Take you to the virtual world",
    image: "images/class.png",
    description:
        "Immerse yourself in virtual reality with these lightweight 3D glasses. Designed for comfort and compatibility, they deliver an engaging and realistic viewing experience.",
  ),
  Product(
    id: 4,
    price: 2000,
    title: "Headphones",
    subTitle: "For long listening hours",
    image: "images/headset.png",
    description:
        "Enjoy extended listening sessions with comfort and clarity. These headphones offer rich sound quality, noise isolation, and an ergonomic design.",
  ),
  Product(
    id: 5,
    price: 2500,
    title: "Voice Recorder",
    subTitle: "Record important moments around you",
    image: "images/speaker.png",
    description:
        "Capture clear audio with this high-quality voice recorder. Ideal for meetings, lectures, and interviews, with easy controls and reliable storage.",
  ),
  Product(
    id: 6,
    price: 7000,
    title: "Computer Cameras",
    subTitle: "High quality and high resolution images",
    image: "images/camera.png",
    description:
        "A high-resolution webcam perfect for video calls and streaming. Delivers sharp images, smooth video, and reliable performance in any environment.",
  ),
  Product(
    id: 7,
    price: 4500,
    title: "Data Show",
    subTitle: "HD Projector",
    image: "images/Data_Show.png",
    description:
        "High quality data show projector suitable for presentations, classrooms, and home cinema.",
  ),
  Product(
    id: 8,
    price: 1800,
    title: "Manette",
    subTitle: "game controller",
    image: "images/Manette.png",
    description:
        "Ergonomic wireless game controller compatible with PC and consoles. Offers precise control, fast response, and long battery life.",
  ),
  Product(
    id: 9,
    price: 12000,
    title: "Robot",
    subTitle: "Smart robot",
    image: "images/Robot.png",
    description:
        "Smart robot designed for learning, entertainment, and basic automation tasks.",
  ),
];
