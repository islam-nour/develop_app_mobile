import 'package:flutter/material.dart';
import 'package:store_app/constant.dart';
import 'package:store_app/product.dart';

class Detailsbody extends StatelessWidget {
  const Detailsbody({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: kBackgroundColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
          ),
          child: Column(
            children: [
              ProductImage(size: size, image: product.image),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: kDefaultPadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Colordote(fillcolor: kTextColor, isselect: true),
                    Colordote(fillcolor: Colors.blueAccent, isselect: false),
                    Colordote(fillcolor: Colors.red, isselect: false),
                  ],
                ),
              ),
              Text(
                product.title,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                "Price:${product.price} DA",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.all(kDefaultPadding / 1.5),
          child: Text(
            product.description,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ],
    );
  }
}

class Colordote extends StatelessWidget {
  const Colordote({super.key, required this.fillcolor, this.isselect = false});
  final Color fillcolor;
  final bool isselect;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: kDefaultPadding / 2.5),
      padding: EdgeInsets.all(2.5),
      height: 24,
      width: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: isselect ? kTextColor : Colors.transparent),
      ),
      child: Container(
        decoration: BoxDecoration(shape: BoxShape.circle, color: fillcolor),
      ),
    );
  }
}

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.size, this.image = ''});

  final Size size;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(
        vertical: kDefaultPadding / 1.5,
        horizontal: kDefaultPadding / 1.5,
      ),
      height: size.width * 0.9,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: size.width * 0.8,
            width: size.width * 0.9,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          Image.asset(
            image,
            height: size.width * 0.9,
            width: size.width * 0.9,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}
