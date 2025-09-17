import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => DashboardState();
}

class DashboardState extends State<Dashboard> {

  horizontalCard(size, heading, date){
    return           Stack(
            children: [
              Container(
                height: size.height / 5,
                width: size.width / 1.5,
                margin: EdgeInsets.only(left: 10),
                decoration: BoxDecoration(  
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
               Positioned(
                bottom: 20, 
                left: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      heading,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      date,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(
                right: 15,
                bottom: 15,
                child: Icon(
                  Icons.play_circle,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ],
          );
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(

        children: [
          SizedBox(height: 60,),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
              horizontalCard(size, "header news 1", "Sept 5, 2025"),
              horizontalCard(size, "header news 2", "Sept 5, 2025"),
              horizontalCard(size, "header news 3", "Sept 5, 2025"),
              horizontalCard(size, "header news 4", "Sept 5, 2025"),
              ],
            ),
          ),

          SingleChildScrollView(
            
            child: Column(
              children: [
                Stack(
                  children: [
                    // ignore: sized_box_for_whitespace
                    Container(
                    height: 100,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      
                    ),
                    child: Icon(
                      Icons.play_circle,
                    ),
                    ),
                    
                  ],
                  
                ),

                Column(
                  children: [
                    Text("heading 1"),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          child: Text("button"),
                        )
                      ],
                    )
                  ],
                )
              
              ],
            ),
          )
        
        ],
      ),
    );
  }
}
