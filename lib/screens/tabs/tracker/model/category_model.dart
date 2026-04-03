import 'package:flutter/material.dart';

class CategoryModel {
  final IconData icon;
  final Color color;
  List<TrackerItemModel> items = [];

  CategoryModel({required this.icon, required this.color});
}

class TrackerItemModel {
  final String title;

  /// 7 days checkbox state (Mon-Sun)
  List<bool> weekChecks;

  TrackerItemModel({required this.title})
    : weekChecks = List.generate(7, (_) => false);
}
