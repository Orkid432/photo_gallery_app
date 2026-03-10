import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BurgerPage(),
    );
  }
}

class BurgerPage extends StatefulWidget {
  const BurgerPage({super.key});

  @override
  State<BurgerPage> createState() => _BurgerPageState();
}

class _BurgerPageState extends State<BurgerPage> {

  double spicy = 0.3;
  int portion = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.arrow_back),
                Icon(Icons.search)
              ],
            ),

            SizedBox(height: 20),

            Center(
              child: SizedBox(
                height: 220,
                child: Image.asset(
                  "images/burger.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Cheeseburger Wendy's Burger",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Row(
              children: [
                Icon(Icons.star, color: Colors.orange, size: 18),
                SizedBox(width: 5),
                Text("4.9 • 26 mins",style: TextStyle(fontWeight: FontWeight.bold),)
              ],
            ),

            SizedBox(height: 10),

            Text(
              "The Cheeseburger Wendy's Burger is a classic fast-food burger that delivers a burst of flavor in every bite. "
                  "It is made with a juicy beef patty cooked to perfection and topped with melted American cheese, "
                  "fresh crispy lettuce, ripe tomatoes, and crunchy pickles.",
              style: TextStyle(
                color: Colors.grey[700],
                height: 1.5,
                fontWeight: FontWeight.normal
              ),
              textAlign: TextAlign.justify,
            ),

            SizedBox(height: 20),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Spicy",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    SizedBox(
                      width: 200,
                      child: Slider(
                        value: spicy,
                        min: 0,
                        max: 1,
                        activeColor: Colors.red,
                        onChanged: (value) {
                          setState(() {
                            spicy = value;
                          });
                        },
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Mild", style: TextStyle(color: Colors.green)),
                        SizedBox(width: 120),
                        Text("Hot", style: TextStyle(color: Colors.red)),
                      ],
                    )
                  ],
                ),

                Column(
                  children: [

                    Text(
                      "Portion",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 10),

                    Row(
                      children: [

                        Container(
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: IconButton(
                            icon: Icon(Icons.remove, color: Colors.white),
                            onPressed: () {
                              setState(() {
                                if (portion > 1) portion--;
                              });
                            },
                          ),
                        ),

                        SizedBox(width: 10),

                        Text(
                          portion.toString(),
                          style: TextStyle(fontSize: 18),
                        ),

                        SizedBox(width: 10),

                        Container(
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: IconButton(
                            icon: Icon(Icons.add, color: Colors.white),
                            onPressed: () {
                              setState(() {
                                portion++;
                              });
                            },
                          ),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
            Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: 25, vertical: 18),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "\$8.24",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black87,
                    padding: EdgeInsets.symmetric(
                        horizontal: 50, vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text("ORDER NOW",
                    style: TextStyle(color: Colors.white),),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Order Successful"),
                          content: Text(
                              "Your burger order has been placed 🍔"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("OK"),
                            )
                          ],
                        );
                      },
                    );

                  },

                )
              ],
            )

          ],
        ),
      ),
    );
  }
}