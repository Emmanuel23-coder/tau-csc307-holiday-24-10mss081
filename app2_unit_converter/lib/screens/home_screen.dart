import 'package:flutter/material.dart';

import 'cgpa_tab.dart';
import 'unit_converter_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: const Text('Smart Calculator')),
        body: const Column(
          children: [
            Material(
              color: Colors.white,
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                tabs: [
                  Tab(text: 'Unit Converter'),
                  Tab(text: 'CGPA Calculator'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [UnitConverterTab(), CgpaTab()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}