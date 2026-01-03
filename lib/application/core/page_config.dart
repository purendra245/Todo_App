import 'package:flutter/material.dart';

class PageConfig {
  final IconData iconData;
  final String name;
  final Widget child;

  const PageConfig({required this.iconData, required this.name, Widget? child})
    : child = child ?? const Placeholder();
}
