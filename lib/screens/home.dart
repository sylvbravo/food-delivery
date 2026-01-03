import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:food_delivery/custom/drawer_design.dart';
import 'package:food_delivery/custom/inner_tab.dart';
import 'package:food_delivery/providers/drawer_provider.dart';
import 'package:food_delivery/tabs/foods.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with TickerProviderStateMixin{
  late final AnimationController _animationController;
  late final AnimationController _rotationController;
  late final AnimationController _slideController;
  late Animation<Offset> _slideLeft;double opacity = 0;
  late Animation<Offset> _slideRight;int index = 0;
  late Animation<double> _rotation;
  final _advancedDrawerController = AdvancedDrawerController();
  List<Map> foods = [
    {
      "name": "Veggie tomato mix",
      "image": "images/food1.png",
      "price": 99.99,
      "description": "lorem ipsum"
    },
    {
      "name": "Chicken fried",
      "image": "images/food2.png",
      "price": 99.99,
      "description": "lorem ipsum"
    },
    {
      "name": "Beef fried",
      "image": "images/food3.png",
      "price": 99.99,
      "description": "lorem ipsum"
    },
    {
      "name": "Chicken fried",
      "image": "images/food4.png",
      "price": 99.99,
      "description": "lorem ipsum"
    },
    {
      "name": "Chicken fried",
      "image": "images/food5.png",
      "price": 99.99,
      "description": "lorem ipsum"
    },
  ];

  @override
  void initState() { 
    super.initState();
    _animationController = AnimationController(duration: Duration(milliseconds: 500), vsync: this);
    _slideRight = Tween<Offset>(begin: Offset(-1, 0), end: Offset(0, 0)).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInQuad));
    _rotationController = AnimationController(duration: Duration(milliseconds: 500), vsync: this);
    _rotation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.easeInQuad)
    );
    _slideController = AnimationController(duration: Duration(milliseconds: 700), vsync: this);
    _slideLeft = Tween<Offset>(begin: Offset(1, 0), end: Offset(0, 0)).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeInQuad));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _slideController.forward();
      _slideController.addStatusListener((status){
        if(status == AnimationStatus.completed){
          _rotationController.forward();
        }
      });
      setState(() { opacity = 1; });
      DrawerProvider drawerProvider = context.read<DrawerProvider>();
      _advancedDrawerController.addListener((){
        drawerProvider.isDrawerVisible = _advancedDrawerController.value.visible;
        if(drawerProvider.isDrawerVisible){
          _animationController.forward();
        }else{
          _animationController.reset();
        }
      });
    });
  }
  
  @override
  Widget build(BuildContext context) {

    return AdvancedDrawer(
      controller: _advancedDrawerController,
      openRatio: .7,
      backdropColor: Colors.deepOrange,
      drawer: Container(
        padding: EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.deepOrange
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100,),
            drawerItem(
              title: "Profile",
              icon: Icons.supervised_user_circle_outlined,
              animation: _slideRight
            ),
            drawerItem(
              title: "Orders",
              icon: Icons.shopping_basket_outlined,
              animation: _slideRight
            ),
            drawerItem(
              title: "Offer and Promo",
              icon: Icons.label,
              animation: _slideRight
            ),
            drawerItem(
              title: "privacy policy",
              icon: Icons.sticky_note_2_outlined,
              animation: _slideRight
            ),
            drawerItem(
              title: "security",
              icon: Icons.shield_outlined,
              underline: false,
              animation: _slideRight
            ),
            Spacer(),
            drawerItem(
              title: "Sign out",
              icon: Icons.logout,
              underline: false,
              animation: _slideRight
            ),
          ],
        ),
      ),
      child: IykeCustomDrawer(
        child: Container(
          padding: EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Color(0XFFF8F8F8),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                spacing: 20,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40,),
                  ScaleTransition(scale: _rotation,child: appBar()),
                  SizedBox(height: 10,),
                  ScaleTransition(
                    scale: _rotation,
                    child: Text("Delicious\nfood for you", style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w600
                    ),),
                  ),
                  AnimatedOpacity(
                    opacity: opacity,
                    curve: Curves.easeIn,
                    duration: Duration(milliseconds: 500),
                    child: SlideTransition(
                      position: _slideLeft,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(100)
                        ),
                        child: TextFormField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Search",
                            prefixIcon: Icon(Icons.search)
                          ),
                        ),
                      ),
                    ),
                  ),
                  SlideTransition(
                    position: _slideLeft,
                    child: IykeCustomTab(
                      length: 8, 
                      onTap: (i) {
                        setState(() {
                          index = i;
                        });
                      },
                      tabs: [
                        Tab(text: "Foods"),
                        Tab(text: "Drinks"),
                        Tab(text: "Snacks"),
                        Tab(text: "Sauce"),
                        Tab(text: "Breakfast"),
                        Tab(text: "Lunch"),
                        Tab(text: "Dinner"),
                        Tab(text: "Snacks"),
                      ], 
                      child: IndexedStack(
                        index: index,
                        children: [
                          Foods(
                              foods: foods,
                              animation: _rotation,
                            ),
                          Text("Drinks"),
                          Text("Snacks"),
                          Text("Sauce"),
                          Text("Breakfast"),
                          Text("Lunch"),
                          Text("Dinner"),
                          Text("Snacks"),
                        ],
                      )
                    ),
                  )
                ],
              ),
            ),
            bottomNavigationBar: ScaleTransition(
              scale: _rotation,
              child: SizedBox(
                height: 30,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.home_rounded, color: Colors.deepOrange,),
                      Icon(Icons.favorite_border),
                      Icon(Icons.person_3_outlined),
                      Icon(Icons.history)
                    ],
                  ),
                )
              ),
            ),
          ),
        )
      )
    );
  }

  Widget appBar() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      InkWell(onTap: () {
        _advancedDrawerController.toggleDrawer();
      },child: Icon(Icons.notes_rounded)),
      Icon(Icons.shopping_cart_outlined)
    ],
  );

  Widget drawerItem({
    required String title, 
    required IconData icon, 
    bool underline = true,
    required Animation<Offset> animation
  }) => SlideTransition(
    position: animation,
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white,),
              SizedBox(width: 10,),
              Text(title, 
                style: TextStyle(
                  color: Colors.white, 
                  fontSize: 18,
                  fontWeight: FontWeight.bold
                ),
              ),
            ],
          ),
          if(underline) Divider(color: Colors.white30, indent: 35,),
        ],
      ),
    ),
  );
}