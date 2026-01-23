
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/radius.dart';
import 'package:flutter/material.dart';

class SearchTextFormFields extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;

  const SearchTextFormFields({
    super.key,
    required this.controller,
    required this.onSearch
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      cursorColor: AppColors.primaryColor,
      textInputAction: TextInputAction.search,
      onFieldSubmitted: (_)=> onSearch(),
      decoration: InputDecoration(
        hintText: "Search products",
        hintStyle: AppTextStyles.primary.copyWith(color: AppColors.grey),
        filled: true,
        fillColor: Colors.white,
        suffixIcon: IconButton(
            onPressed: onSearch,
            icon: Icon(Icons.search)
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .zero,
          borderSide: BorderSide(style: BorderStyle.none),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: .zero,
          borderSide: BorderSide(style: BorderStyle.none),
        ),
        border: OutlineInputBorder(
          borderRadius: .zero,
          borderSide: BorderSide(style: BorderStyle.none),
        ),
      ),
    );
  }
}
