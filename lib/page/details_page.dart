import 'package:flutter/material.dart';
import 'package:recipe_app/recipe_model/recipe_model.dart';

class DetailsPage extends StatelessWidget {
  final Recipes recipe;
  const DetailsPage({super.key,required this.recipe});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Details page'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Stack(
               clipBehavior: Clip.none,
              children: [
                Image.network(
                  recipe.image.toString(),
                  height: 350,
                  width: size.width,
                  fit: BoxFit.cover,),
                Positioned(
                  bottom: -65,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 25),
                    child: Container(
                      height: 170,
                      width: size.width,
                      decoration: BoxDecoration(
                        color: Colors.orange[400],
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 3,
                            spreadRadius: 4,
                            offset: Offset(3, 3),
                          )
                        ]
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(recipe.name.toString(),style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),),
                                  Text(recipe.tags.toString(),style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),)
                                ],
                              ),
                            ),
                          Column(
                            children: [
                              Container(
                                height: 65,
                                width: size.width,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(7),bottomRight: Radius.circular(7)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.star,color: Colors.orange,),
                                        Text(recipe.rating.toString()),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.timer,color: Colors.blue),
                                        Text(recipe.cookTimeMinutes.toString()),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.accessibility,color: Colors.black),
                                        Text(recipe.caloriesPerServing.toString()),
                                      ],
                                    ),
                                  ],
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                )
              ],
             ),
        
        
        
        
            Column(
              children: [
                SizedBox(height: 80,),
                Text("Ingredients",style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),),
               Padding(
                 padding: const EdgeInsets.only(left: 26),
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children:
                     List.generate(recipe.ingredients!.length, (index) {
                         return Text("-${recipe.ingredients![index]}",style: TextStyle(
                           fontSize: 20,
                         ),);
                       },
                     ),
        
                 ),
               )
              ],
            ),
            const SizedBox(height: 12,),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: Text('Instruction',style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(recipe.instructions!.length, (index) {
                  return Text(recipe.instructions![index],style: TextStyle(
                    fontSize: 22,
                  ),);
                },)

              ),
            )
        
        
          ],
                 ),
      ),

    );

  }
}
