import 'package:flutter/material.dart';
import 'package:food_delivery/providers/drawer_provider.dart';
import 'package:provider/provider.dart';

class IykeCustomDrawer extends StatelessWidget {
  final Widget child;
  const IykeCustomDrawer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    bool drawerIsVisible = context.watch<DrawerProvider>().isDrawerVisible;
    
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox.expand(),
        Positioned(
          child: AnimatedContainer(
            duration: Duration(milliseconds: 500),
            height: drawerIsVisible ? MediaQuery.of(context).size.height : 0,
            decoration: BoxDecoration(
              color:Colors.white24,
              borderRadius: BorderRadius.circular(30)
            ),
          ),
        ),
        Positioned(
          top: drawerIsVisible ? -30 : 0,
          left: drawerIsVisible ? 30 : 0,
          right: 0,
          bottom: drawerIsVisible ? 30 : 0,
          child: child,
        )
      ],
    );
  }
}