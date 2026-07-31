import 'package:flutter/material.dart';
import 'package:store_app/constant.dart';
import 'package:store_app/product.dart';
import 'package:store_app/widjet/detail/detail_body.dart';

class Deatailsscreen extends StatelessWidget {
  const Deatailsscreen({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: details(context),
      body: Detailsbody(product: product),
    );
  }

  AppBar details(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            "Return",
            style: TextStyle(
              color: kPrimaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
          const SizedBox(width: 1),
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_forward_ios),
            color: kPrimaryColor,
          ),
        ],
      ),
    );
  }
}
