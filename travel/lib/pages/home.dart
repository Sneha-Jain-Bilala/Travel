import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:travel/pages/detail_page.dart';
import 'package:travel/services/support_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int buttonclick = 0;

  @override
  Widget build(BuildContext context) {
    List<String> arr = ["Asia", "Europe", "South America"];
    List<Map<String,String>> map =[ {
      "name" : "Bali",
      "country" : "Indonesia",
      "image" : "assets/images/bali.jpg"
    },  {
      "name" : "France",
      "country" : "Europe",
      "image" : "assets/images/france.jpg"
    },  {
      "name" : "Bali",
      "country" : "Indonesia",
      "image" : "assets/images/bali.jpg"
    }];

    // print(map.keys);
    // print(map.values);  
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 217, 227, 218),
      body: Container(
        
        margin: EdgeInsets.only(top: 50.0, left: 20.0,right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Hello Panduu", style: AppWidget.headlineTextStyle(22.0,true), ),
                  Text("Welcome to Tripguide", style: AppWidget.headlineTextStyle(16,false),)
                ],
              ),

              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(60),
                child: Image.asset("assets/images/girl.jpg", height: 70, width: 70, fit :BoxFit.cover,) ,
              )
            ],
          ),

          SizedBox(height: 20,),
          
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(left: 20),
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(50)),
                  child: Center(
                    child: TextField(
                      decoration: InputDecoration(border: InputBorder.none, hintText: "Search locations.."),
                    ),
                  ),
                
                ),
              ),

              SizedBox(width: 10,),

              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(60)),
                child: Image.asset("assets/images/filter.png",height:30, width: 30, color: Colors.white,),
              )
            ],
          ),

          SizedBox(height: 20.0,),

          Text("Select your next trip", style:AppWidget.headlineTextStyle(20.0, true )),

          SizedBox(height: 20.0,),

          Container(
            height: 50,
            
            child: ListView.builder(itemCount: arr.length,scrollDirection : Axis.horizontal,itemBuilder:(context, index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    buttonclick = index;
                  });
                },
                child: Container(
                  width: 120,
                  margin: EdgeInsets.only(right:20),
                  padding: EdgeInsets.only(left: 20,right: 20),
                  decoration: BoxDecoration(color: (buttonclick == index) ? Colors.black : Colors.white, borderRadius: BorderRadius.circular(80)),
                  child: Center(child: Text(arr[index], style: TextStyle(color: (buttonclick == index) ? Colors.white : Colors.black, fontWeight: FontWeight.w700),), ),
                
                ),
              );

            

              

              

              

            },),
          ),

          SizedBox(height: 20,),

          Center(
            child: Stack(
              children :[
                Container(
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(30),
                    child: Image.asset(map[buttonclick]["image"] ?? "assets/images/bali.jpg", height: 450, width: 380, fit: BoxFit.cover)),
                ),

                Container(
                  height: 450, width: 380,
                  decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color.fromARGB(23, 0, 0, 0), Color.fromARGB(28, 0, 0, 0)], begin:Alignment.topLeft, end: Alignment.topRight), borderRadius: BorderRadius.circular(30)),
                  child: Text(""),
                ),

                Container(
                  padding: EdgeInsets.only(left: 20),
                  margin: EdgeInsets.only(right: 30, top: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                      Container(

                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(border: Border.all(color: Colors.white,), borderRadius: BorderRadius.circular(60)),
                        child: Icon(Icons.favorite_outline, color: Colors.white, size: 30,),
                      )
                    ],),

                    SizedBox(height: 220,),

                    Text("Brazil",style: TextStyle(color: Colors.white, fontFamily: "Poppins",  fontSize: 20)),
                    Text("South America",style: TextStyle(color: Colors.white, fontFamily: "Poppins",  fontSize: 24)),

                    SizedBox(height: 10,),

                    Container(
                      padding: EdgeInsets.only(right: 10),
                      height: 60,
                      decoration: BoxDecoration(color: const Color.fromARGB(82, 255, 255, 255), borderRadius: BorderRadius.circular(60)),

                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(context, CupertinoPageRoute(builder:(context) => DetailPage(),));
                        },
                        child: Row(
                          children: [
                            Spacer(),
                            Text("See More", style: TextStyle(color: Colors.white, fontFamily: "Poppins", fontSize: 20),),
                        
                            SizedBox(width: 100,),
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(60)),
                              child: Icon(Icons.arrow_forward_ios,color: Colors.black,),
                            )
                          ],
                        ),
                      ),
                    )
                  

                  ],),
                )

              ] 
            ),
          ),
          SizedBox(height: 30),
          Container(

            width:MediaQuery.of(context).size.width,
            decoration: BoxDecoration(color: Colors.black),
            child: Row(children: [

              Container(
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.only(left: 30, right: 30),
                height: 60,
                width: 60,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(60)),
                child: Icon(Icons.home_outlined, color: Colors.black, size: 30,),
              ),

              SizedBox(width: 40,),

              Icon(Icons.favorite_outline, color: Colors.white, size: 35,),

              SizedBox(width: 40,),
              Icon(Icons.person_outline, color: Colors.white, size: 35,),

              SizedBox(width: 40,),

              Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 35,),
            ],),          )


          ],



      ),),
      
    );
  }
}