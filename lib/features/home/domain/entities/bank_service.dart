// import';
import 'package:flutter/material.dart';

class BankService {
  final String title;
  final String subtitle;
  final String iconPath;
  final Color? iconColor;
  final int servicesCatalog;
  final bool ishome;
  List children;
  BankService? parint;

  BankService({
    required this.title,
    required this.subtitle,
    required this.iconPath,
    this.iconColor,
    required this.servicesCatalog,
    required this.ishome,
    this.parint,
    this.children = const [],
  }) {
    // بمجرد إنشاء الأب، نمر على الأبناء ونخبرهم أن هذا الكائن هو والدهم
    for (var child in children) {
      child.parint = this;
    }
  }
}
