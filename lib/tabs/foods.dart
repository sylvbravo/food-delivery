import 'package:flutter/material.dart';
import 'package:food_delivery/tabs/food_details.dart';

class Foods extends StatelessWidget {
  final List<Map> foods;
  final Animation<double> animation;
  const Foods({super.key, required this.foods, required this.animation});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 330,
      child: ListView.builder(
        clipBehavior: Clip.none,
        scrollDirection: Axis.horizontal,
        itemCount: foods.length,
        itemBuilder: (context, i) => Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            InkWell(
              onTap: (){
                Navigator.push(context, 
                MaterialPageRoute(builder: (context) => FoodDetails(food: foods[i])));
              },
              child: Card(
                elevation: 3,
                margin: EdgeInsets.only(right: 20, bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)
                ),
                child: Container(
                  width: 200,
                  height: 250,
                  padding: EdgeInsets.only(top: 60, bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(foods[i]['name'], textAlign: TextAlign.center, style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold
                        ),),
                        Text("\$${foods[i]['price']}", textAlign: TextAlign.center, style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange
                        ),)
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 30,
              left: 0,
              right: 0,
              child: Center(
                child: Hero(
                  tag: foods[i]['image'],
                  flightShuttleBuilder: (flightContext, animation, flightDirection, fromHeroContext, toHeroContext) {
                    return RotationTransition(
                      turns: animation.drive(Tween(begin: 0, end: 1)),
                      child: toHeroContext.widget,
                    );
                  },
                  child: RotationTransition(
                    turns: animation,
                    child: SizedBox(
                      width: 150,
                      height: 150,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image(
                          image: AssetImage(foods[i]['image']),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            )
          ],
        )
      ),
    );
  }
}