import 'package:flutter/material.dart';

import '../widgets/app_background.dart';
import 'cgpa_tab.dart';
import 'converter_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: AppBackground(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              title: const Text('Student tools'),
              bottom: const PreferredSize(
                preferredSize: Size.fromHeight(kTextTabBarHeight),
                child: Center(
                  heightFactor: 1,
                  child: SizedBox(
                    width: 520,
                    child: TabBar(
                      indicatorWeight: 4,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelStyle: TextStyle(fontWeight: FontWeight.w700),
                      tabs: [Tab(text: 'Converter'), Tab(text: 'CGPA')],
                    ),
                  ),
                ),
              ),
            ),
            body: const SafeArea(
              child: TabBarView(children: [ConverterTab(), CgpaTab()]),
            ),
          ),
        ),
      ),
    );
  }
}
