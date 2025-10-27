import 'dart:io';

import 'package:flutter/material.dart';
import 'package:recipe_app/controller/recipe_controller.dart';
import 'package:recipe_app/page/details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

   Recipies recipiController = Recipies();


    @override
  void initState() {
    // TODO: implement initState
    super.initState();
    recipiController.recipeItems();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: Text('Recipe App'),
          backgroundColor: Colors.deepPurple[400],
          centerTitle: true,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0,),
              child: Text('10% of Discount every product..',style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
                fontSize: 20,
              ),),
            ),
           Container(
                height: 250,
                child: GridView.builder(
                    scrollDirection:  Axis.horizontal,
                    itemCount: recipiController.recipes.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 1),
                    itemBuilder: (context, index) {
                      final reci = recipiController.recipes[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage(recipe: reci),));
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.shade100,
                                  spreadRadius: 12.4,
                                  offset: Offset(3, 4),
                                  blurRadius: 12,
                                )
                              ]
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                                child: Stack(
                                  children: [
                                    Image.network(reci.image.toString()),
                                    Positioned(
                                      bottom: 0,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                         color: Colors.black26,
                                        padding: EdgeInsets.all(10),
                                        child:Row(
                                          children: [
                                            RichText(text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: reci.name,style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15,
                                                  color: Colors.white,
                                                )
                                                ),
                                              ]
                                            )),
                                            Spacer(),
                                            Icon(Icons.star,color: Colors.orange,),
                                            Text(reci.rating.toString(),style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                )),
                          ),
                        ),
                      );
                    },),
              ),


            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('For you',style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('See All',style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        color: Colors.grey[600],
                      ),),
                    ),

                  ],
                ),
                 ]
              ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: GridView.builder(
                      itemCount: recipiController.recipes.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                        ),
                        itemBuilder:(context, index) {
                          final recip = recipiController.recipes[index];
                          return Stack(children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage(recipe: recip),));
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                ),
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Column(
                                      children: [
                                        Image.network(recip.image.toString()),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          // child: Text(recip.name.toString(),style: TextStyle(
                                          //   fontWeight: FontWeight.bold,
                                          //   fontSize: 17,
                                          // ),),
                                          child: RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                      text: recip.name,style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20,
                                                  )
                                                  ),
                                                  TextSpan(
                                                      text: recip.name,style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20,
                                                  )
                                                  ),
                                                ]
                                              )
                                          ),
                                        ),
                                      ],
                                    ),
                                ),

                              ),
                            )
                          ],);
                        },
                    ),
                  ),
                )
              ],
            ));
    //       ],
    //     ),
    // );
  }
}
