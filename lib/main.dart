import 'package:flutter/material.dart';
import 'package:tasbih_counter/app_text_style.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {



  @override
  Widget build(BuildContext context) {

    return Scaffold(
   appBar: AppBar(
     backgroundColor: Color(0xFFFFFFFF),
     titleSpacing: 8,

     title:
         Row(

           children: [

             Image.asset("assests/images/back_button.png",width: 20,),
             SizedBox(width: 6,),
             Text("Tasbih Counter",style: AppTextStyle.tittleBlack16,),

           ],
         ),
     actions: [
         Padding(
           padding: const EdgeInsets.only(right: 16),


             child: Container(
               height: 30,
               width: 30,

               decoration: BoxDecoration(

                 borderRadius: BorderRadius.circular(40),
                 color: Color(0xFFCEC5D8)   ,
                 image: DecorationImage(image: AssetImage("assests/images/bell_outline.png"))
               ),
             ),
           ),

     ],

         ),
      body:  Column(

          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),


               child: Container(

                height: 447,

                  width:MediaQuery.sizeOf(context).width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    image: DecorationImage(image: AssetImage("assests/images/tasbih_main_container.png"),
                   fit: BoxFit.fill),


                  ),
                  child:Column(
                    children: [
                      SizedBox(height: 30,),
                      Text("الله أكبر",style: AppTextStyle.titlewhite20,),
                      SizedBox(height: 30,),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Container(
                      height: 22,
                      width: 66,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Color(0xFFFFFFFF).withOpacity(.65),
                      ),
                      alignment: Alignment.center,
                        child: Text("0:00:40",style: AppTextStyle.titleviolate14,),

                    ),
                  ),
                      SizedBox(height: 20,),
                      Text("Tasbih Counter",style: AppTextStyle.titlewhite20,),
                      SizedBox(height: 20,),
                      Text("046",style: AppTextStyle.titlewhite201,),
                      SizedBox(height: 20,),
                      Image.asset("assests/images/slider_button.png"),
                      SizedBox(height: 20,),




                                    Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Container(
                                              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                            decoration:BoxDecoration(
                                              color: Color(0xFFFFFFFF),
                                              borderRadius: BorderRadius.circular(5),
                                            ),
                                            child: Image.asset("assests/images/refresh_button.png"),
                                          ),

                                                              Container(
                                                                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                                                decoration:BoxDecoration(
                                                                  color: Color(0xFFFFFFFF),
                                                                  borderRadius: BorderRadius.circular(5),
                                                                ),
                                                           child: Text("Stop",style: AppTextStyle.titleviolate14,),
                                                              ),
                                          Container(
                                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                            decoration:BoxDecoration(
                                              color: Color(0xFFFFFFFF),
                                              borderRadius: BorderRadius.circular(5),

                                            ),
                                            child: Image.asset("assests/images/pause_button.png"),

                                          ),
                                        ],
                                      ),
                                    ),

                                  ],
                                ),



                  ),


              ),
            SizedBox(height: 16),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),

              child: Text(
                  "Add Theme",style: AppTextStyle.tittleBlack16,
                 textAlign: TextAlign.left,),

              ),
            SizedBox(height: 12,),
         Padding(
           padding: const EdgeInsets.symmetric(horizontal: 20),
           child: Row(
             mainAxisAlignment: MainAxisAlignment.start,
             children: [
               Expanded(child:
               Container(
               height: 155,
                 width: 158,

                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(5),
           image: DecorationImage(image: AssetImage("assests/images/black_Tasbih_theme.png",

               ),

             fit: BoxFit.cover,
              ),

                 ),

               ),),
               SizedBox( width:16),
               Expanded(

                 child: Container(
                   height: 155,
                     width: 158,
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(5),
                     image: DecorationImage(image: AssetImage("assests/images/blue_tasbih_theme.png"),
                       fit: BoxFit.cover,),



                 )
                 ),
    )],
           ),
         )
          ],
 

      ),

        bottomNavigationBar: BottomNavigationBar(
         // Keeps all labels visible
          backgroundColor: const Color(0xFF764CA5), // Matches your theme purple

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined),
              label: 'Calendar',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.access_time),
              label: 'Schedule',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'Setting',
            ),
          ],
        )

    );




  }
}
