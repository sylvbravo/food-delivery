import 'package:flutter/material.dart';

class FoodDetails extends StatefulWidget {
  final Map food;
  const FoodDetails({super.key, required this.food});

  @override
  State<FoodDetails> createState() => _FoodDetailsState();
}

class _FoodDetailsState extends State<FoodDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 70,),
          appBar(),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Hero(
                tag: widget.food['image'],
                child: SizedBox(
                  width: 350,
                  height: 350,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(1000),
                    child: Image(
                      image: AssetImage(widget.food['image']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Text(
            widget.food['name'],
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "\$${widget.food['price']}",
            style: const TextStyle(
              fontSize: 20,
              color: Colors.deepOrange,
              fontWeight: FontWeight.bold,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              "Iure quas adipisci. Assumenda qui quis sapiente ducimus nulla assumenda. \n\nQuas vitae distinctio quo veniam molestiae. Ipsam ut vitae cum aliquid ad. \n\nProvident autem mollitia est similique exercitationem illo sed. Non nulla sed debitis quia perferendis natus cum aliquid. ${widget.food['description']}",
              textAlign: TextAlign.left,
              style: const TextStyle(
                fontSize: 18,
              ),
            ),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width - 40,
            height: 50,
            child: TextButton(
              onPressed: (){}, 
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.deepOrange),
                foregroundColor: WidgetStatePropertyAll(Colors.white),
                shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)
                ))
              ),
              child: Text("Add to cart")
            ),
          )
        ],
      ),
    );
  }

  Widget appBar() => Padding(
    padding: const EdgeInsets.only(left: 20.0, right: 20),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(onTap: () {
          Navigator.pop(context);
        },child: Icon(Icons.arrow_back)),
        Icon(Icons.shopping_cart_outlined),
      ],
    ),
  );
}