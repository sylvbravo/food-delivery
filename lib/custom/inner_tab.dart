import 'package:flutter/material.dart';

class IykeCustomTab extends StatelessWidget {
  final int length;
  final List<Tab> tabs;
  final Function(int)? onTap;
  final Widget child;
  const IykeCustomTab({super.key, required this.length, required this.tabs, this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            onTap: onTap,
            labelColor: Colors.deepOrange,
            indicatorColor: Colors.deepOrange,
            indicatorSize: TabBarIndicatorSize.tab,
            automaticIndicatorColorAdjustment: false,
            tabAlignment: TabAlignment.start,
            dividerHeight: 0,
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontSize: 17),
            tabs: tabs,
          ),
          SizedBox(height: 20,),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: child,
          )
        ],
      ),
    );
  }
}