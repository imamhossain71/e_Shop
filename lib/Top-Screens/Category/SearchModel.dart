import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  late final String title;
  late final String image;
  late final VoidCallback onPress;

  CategoryModel({
    required this.title,
    required this.image,
    required this.onPress,
  });
}


