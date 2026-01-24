import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/alignments.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:flutter/material.dart';

class RatingWidget extends StatelessWidget {
  final double rating;

  const RatingWidget({
    super.key,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainStart,
      children: List.generate(rating.floor(), (index){
        return Icon(
          Icons.star,
          color: Colors.amber,
          size: 16,
        );
      }),
    );
  }
}
