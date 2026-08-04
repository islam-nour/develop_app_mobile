import 'package:flutter/material.dart';
import 'package:journey_app/App_data.dart';
import 'package:journey_app/widjet/category_item.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: const EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200,
        childAspectRatio: 7 / 9,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      children: [
        ...categories.map(
          (catData) => Categoryitem(
            id: catData.id,
            title: catData.title,
            imageUrl: catData.imageUrl,
          ),
        ),
      ],
    );
  }
}
