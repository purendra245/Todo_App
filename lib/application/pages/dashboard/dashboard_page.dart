import 'package:flutter/material.dart';
import 'package:todo_app/application/core/page_config.dart';

class DashboardPage extends StatelessWidget {
  static const pageConfig = PageConfig(
    iconData: Icons.dashboard_rounded,
    name: 'Dashboard',
    child: DashboardPage(),
  );

  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.purpleAccent);
  }
}
