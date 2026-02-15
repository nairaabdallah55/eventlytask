import 'package:flutter/material.dart';

class EditEventCategorySelector extends StatefulWidget {
  final Function(String) onCategorySelected;

  const EditEventCategorySelector({
    super.key,
    required this.onCategorySelected,
  });

  @override
  State<EditEventCategorySelector> createState() =>
      _EditEventCategorySelectorState();
}

class _EditEventCategorySelectorState
    extends State<EditEventCategorySelector> {

  String selectedCategory = "";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  Widget buildCategoryItem(String imagePath, String categoryName) {
    final bool isSelected = selectedCategory == categoryName;

    return GestureDetector(
      onTap: () => selectCategory(categoryName),
      child: Opacity(
        opacity: isSelected ? 1 : 0.6,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            imagePath,
            height: 40,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: buildCategoryItem(
              'assets/images/All.png',
              'Book Club',
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: buildCategoryItem(
              'assets/images/Sport.png',
              'Sport1',
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: buildCategoryItem(
              'assets/images/Birthday.png',
              'Birthday',
            ),
          ),
        ],
      ),
    );
  }
}