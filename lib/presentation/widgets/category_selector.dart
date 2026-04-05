import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/converter_provider.dart';


class CategorySelector extends StatelessWidget {
  const CategorySelector({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConverterProvider>();
    return Row(
      spacing: 1,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(provider.categories.length, (index) {
        final category = provider.categories[index];
        final isSelected = provider.selectedCategoryIndex == index;
        return GestureDetector(
          onTap: () => context.read<ConverterProvider>().selectCategory(index),
          child: Container(
            width: 124,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.blueAccent
                  : Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black45,
                  blurRadius: 10,
                  offset: Offset(0, 9),
                  spreadRadius: 0.4,
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  category.name,
                  style: isSelected
                      ? TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
                : TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}