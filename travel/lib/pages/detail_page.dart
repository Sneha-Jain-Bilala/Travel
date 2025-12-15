import 'package:flutter/material.dart';
import 'package:travel/pages/home.dart';
import 'package:travel/services/support_widget.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  List<Map<String, String>> list_map = [
    {
      "image": "assets/images/bali.jpg",
      "image_name" : "Iconic Bali",
      "days": "8 days * from \$500/person",
      "rating": "4.6",
      "reviews_count": "56 reviews",
    },

    {
      "image": "assets/images/france.jpg",
      "image_name" : "Iconic France",
      "days": "8 days * from \$500/person",
      "rating": "4.6",
      "reviews_count": "56 reviews",
    },

    {
      "image": "assets/images/brazil.jpg",
      "image_name" : "Iconic Brazil",
      "days": "8 days * from \$500/person",
      "rating": "4.6",
      "reviews_count": "56 reviews",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            Image.asset(
              "assets/images/brazil.jpg",
              height: MediaQuery.of(context).size.height / 3,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),
            Container(
              margin: EdgeInsets.only(top: 40, left: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(Icons.arrow_back),
                  ),

                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(Icons.favorite_outline),
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.only(left: 20),
              margin: EdgeInsets.only(
                top: MediaQuery.of(context).size.height / 3.4,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              width: MediaQuery.of(context).size.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Rio de janerio",
                        style: AppWidget.headlineTextStyle(24.0, false),
                      ),
                      Container(
                        padding: EdgeInsets.only(
                          left: 10.0,
                          right: 10.0,
                          top: 5.0,
                          bottom: 5.0,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color.fromARGB(82, 0, 0, 0),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(60),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.star_outline),
                            SizedBox(width: 5.0),
                            Text(
                              "5.0",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        child: Image.asset(
                          "assets/images/brazil1.jpg",
                          height: 30,
                          width: 40,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 10.0),
                      Text(
                        "Brazil",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: 'Poppins',
                          fontSize: 16.0,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "143 reviews",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.0),
                  Text(
                    "Learning never ends because curiosity fuels growth, mistakes teach resilience, and consistent effort transforms days into meaningful progress over time for anyone willing to try. ",
                    style: TextStyle(
                      color: const Color.fromARGB(170, 0, 0, 0),
                      fontSize: 13,
                      fontFamily: 'Poppins',
                    ),
                  ),

                  SizedBox(height: 10.0),
                  Text(
                    "Read More ",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: Colors.black,
                      fontSize: 13,
                      fontFamily: 'Poppins',
                    ),
                  ),

                  SizedBox(height: 20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Upcoming Tours",
                        style: AppWidget.headlineTextStyle(22.0, true),
                      ),
                      Text(
                        "See All ",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.black,
                          fontSize: 13,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.0,),

                  Container(
                    height:300.0,
                    child: ListView.builder(itemCount: list_map.length, scrollDirection: Axis.horizontal, itemBuilder:(context, index,) {
                      return Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          children: [
                            ClipRRect(child: Image.asset(list_map[index]["image"]?? "assets/images/bali.jpg", height: 150, width: 150,fit: BoxFit.cover)
                            , borderRadius: BorderRadiusGeometry.circular(20),),
                            Text(list_map[index]["image_name"]?? "assets/images/bali.jpg", style: TextStyle(color: Colors.black,fontWeight:FontWeight.w700 ),),
                            Text(list_map[index]["days"]?? "assets/images/bali.jpg", style: TextStyle( color: const Color.fromARGB(63, 0, 0, 0))),
                            Row(
                              children: [
                                Icon(Icons.star_outline, size: 10,),
                                Text(list_map[index]["rating"]?? "assets/images/bali.jpg", style: TextStyle(color: const Color.fromARGB(63, 0, 0, 0))),
                    
                                SizedBox(width: 10.0,),
                    
                                Text(list_map[index]["reviews_count"]?? "assets/images/bali.jpg", style: TextStyle(color: const Color.fromARGB(63, 0, 0, 0))),
                    
                                
                              ],
                            )
                            
                    
                          ]
                          
                    
                        ),
                    
                      
                    
                      );
                    },),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
