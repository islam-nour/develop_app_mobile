import 'package:flutter/material.dart';
import 'package:store_app/constant.dart';
import 'package:store_app/product.dart';

class Products extends StatelessWidget {
  const Products({
    super.key,
    this.itemindex = 0,
    required this.product,
    required this.onPress,
  });
  final int itemindex;
  final Product product;
  final VoidCallback onPress;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      alignment: Alignment.bottomCenter,
      margin: const EdgeInsets.symmetric(
        horizontal: kDefaultPadding,
        vertical: kDefaultPadding / 2,
      ),
      height: 175,
      child: InkWell(
        onTap: onPress,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 145,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(255, 18, 18, 18),
                      blurRadius: 13,
                      offset: Offset(6, 6),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: -6,
              child: Container(
                height: 165,
                width: 165,
                child: Image.asset(product.image, fit: BoxFit.cover),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: SizedBox(
                height: 145,
                width: size.width - 166,
                child: Padding(
                  padding: const EdgeInsets.only(left: 24, top: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Text(
                          product.title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Spacer(),
                      Text(
                        product.subTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          fontFamily: 'Roboto',
                          color: Color.fromRGBO(75, 74, 74, 0.494),
                        ),
                      ),
                      Spacer(),
                      Container(
                        padding: EdgeInsets.all(8),
                        margin: EdgeInsets.only(bottom: 6),
                        child: Text(
                          "prix :${product.price} DA",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        decoration: BoxDecoration(
                          color: kSecondaryColor,
                          borderRadius: BorderRadius.circular(17),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
