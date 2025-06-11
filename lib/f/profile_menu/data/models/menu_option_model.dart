import 'package:flutter/material.dart';

class MenuOptionModel {
  final String iconPath;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;

  MenuOptionModel({
    required this.iconPath,
    required this.title,
    this.subtitle,
    this.onTap,
    this.trailing,
  });
}
