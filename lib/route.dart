import 'package:flutter/material.dart';
import 'responsive.dart';
import 'home.dart';


class routing extends StatefulWidget {
  const routing({super.key});
  @override
  State<routing> createState() => _HomeState();
}

class _HomeState extends State<routing> {
  bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }
  var _selectedIndex = 0;


  final ScrollController _jump0 = ScrollController();



  // List of pages that correspond to each BottomNavigationBar item
  final List<Widget> _pages = [
    Mainhome(),


    // Home(),
    // Services(),
    // Product(),
    // About(),
    // Blog(),
    // Contact(),
    // Privacypolicy()
  ];

  bool _isHovering = false;

  void _onHover(bool hovering) {
    setState(() {
      _isHovering = hovering;
    });
  }


  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(
        child: SelectableRegion(
          focusNode:  FocusNode(),


          selectionControls: MaterialTextSelectionControls(),
          child: Container(

            decoration: BoxDecoration(
                color: Colors.black
            ),

            child: Column(
              children: [

                //drawer
                if(Responsive.isMobile(context) || Responsive.isTablet(context))
                  Row(

                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [


                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.blue, // Set any color you'd like here
                        child: ClipOval(
                          child: Image.asset(
                            'assets/logo/logo.png',
                            fit: BoxFit.cover,
                            width: 100, // Match the diameter of CircleAvatar for a full fit
                            height: 100,
                          ),
                        ),
                      ),







                      Padding(
                        padding: const EdgeInsets.only(left: 15.0,top: 18),
                        child: Row(
                          children: [
                            // Text('sabbirhossen',style: TextStyle(
                            //     color: Colors.white,
                            //     fontWeight: FontWeight.bold,
                            //     fontSize: 20
                            // ),),


                            Column(
                              mainAxisAlignment:MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    // AnimatedTextKit(
                                    //   animatedTexts: [
                                    //     WavyAnimatedText('Peart Soft',textStyle: TextStyle(color:Colors.white, fontSize: 25, fontWeight: FontWeight.bold)
                                    //
                                    //     ),
                                    //   ],
                                    //
                                    //   totalRepeatCount: 100000,
                                    //   isRepeatingAnimation: true,
                                    //   pause: const Duration(milliseconds: 10000),
                                    //   // displayFullTextOnTap: true,
                                    //   // stopPauseOnTap: true,
                                    //   // onTap: () {
                                    //   //   print("Tap Event");
                                    //   // },
                                    // ),


                                    Text("Crop Mentor",style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 18      ),),


                                    Padding(
                                      padding: const EdgeInsets.only(left: 5.0),
                                      child: Icon(
                                        Icons.circle,
                                        size: 12.0, // Adjust size for the dot
                                        color: Colors.green, // Set dot color
                                      ),
                                    ),
                                  ],
                                ),
                                Text('রোগ শনাক্তকরণ থেকে চাষ পরিকল্পনা পর্যন্ত',style: TextStyle(
                                    color: Colors.greenAccent,
                                    fontSize: 9
                                ),)

                              ],
                            ),




                          ],
                        ),
                      ),
                      Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 25.0,top: 25),
                        child: InkWell(
                            onTap: () {
                              showTopSheet(context);
                            },
                            child: Icon(Icons.menu,color: Colors.yellow,)),
                      )
                    ],
                  ),
                //web bar
                if(Responsive.isDesktop(context))
                  Container(
                    height: 60,
                    child: Row(
                      children: [

                        Padding(
                          padding: const EdgeInsets.only(left: 10.0,top: 5),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.blue, // Set any color you'd like here
                            child: ClipOval(
                              child: Image.asset(
                                'assets/logo/logo.png',
                                fit: BoxFit.cover,
                                width: 100, // Match the diameter of CircleAvatar for a full fit
                                height: 100,
                              ),
                            ),
                          ),
                        ),






                        Padding(
                          padding: const EdgeInsets.only(left: 10.0),
                          child:

                          // Text('Sabbir Hossen',style: TextStyle(
                          //   color: Colors.white,
                          //   fontWeight: FontWeight.bold,
                          //   fontSize: 35
                          // ),),




                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Column(
                              mainAxisAlignment:MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    // AnimatedTextKit(
                                    //   animatedTexts: [
                                    //     WavyAnimatedText('Peart Soft',textStyle: TextStyle(color:Colors.white, fontSize: 25, fontWeight: FontWeight.bold)
                                    //
                                    //     ),
                                    //   ],
                                    //
                                    //   totalRepeatCount: 100000,
                                    //   isRepeatingAnimation: true,
                                    //   pause: const Duration(milliseconds: 10000),
                                    //   // displayFullTextOnTap: true,
                                    //   // stopPauseOnTap: true,
                                    //   // onTap: () {
                                    //   //   print("Tap Event");
                                    //   // },
                                    // ),
                                    //

                                    Text("Cropmentor"),


                                    Padding(
                                      padding: const EdgeInsets.only(left: 5.0),
                                      child: Icon(
                                        Icons.circle,
                                        size: 12.0, // Adjust size for the dot
                                        color: Colors.green, // Set dot color
                                      ),
                                    ),
                                  ],
                                ),
                                Text('রোগ শনাক্তকরণ থেকে চাষ পরিকল্পনা পর্যন্ত',style: TextStyle(
                                    color: Colors.greenAccent,
                                    fontSize: 9
                                ),)

                              ],
                            ),
                          ),


                        ),


                        Spacer(),

                        //bnavigation

                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: TextButton(onPressed: (){

                            _onItemTapped(0);
                            _jump0.jumpTo(0);
                          }, child:Text('প্রথমপাতা',style: TextStyle(
                            color: _selectedIndex ==0 ? Colors.green:Colors.white,
                            fontSize:20,
                            fontWeight: FontWeight.bold,
                          ),) ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: MouseRegion(
                            onHover:(_) => _onHover(true),
                            onExit: (event) => _onHover(false),
                            child: TextButton(onPressed: (){
                              _onItemTapped(1);
                              _jump0.jumpTo(0);
                            }, child:Text('কৃষিবিদ',style: TextStyle(
                              color: _selectedIndex ==1 ? Colors.green:Colors.white,
                              fontSize:20,
                              fontWeight: FontWeight.bold,
                            ),) ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: MouseRegion(
                            onHover:(_) => _onHover(true),
                            onExit: (event) => _onHover(false),
                            child: TextButton(onPressed: (){
                              _onItemTapped(2);
                              _jump0.jumpTo(0);
                            }, child:Text('কেনাবেচা',style: TextStyle(
                              color: _selectedIndex ==2 ? Colors.green:Colors.white,
                              fontSize:20,
                              fontWeight: FontWeight.bold,
                            ),) ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: MouseRegion(
                            onHover:(_) => _onHover(true),
                            onExit: (event) => _onHover(false),
                            child: TextButton(onPressed: (){
                              _onItemTapped(3);
                              _jump0.jumpTo(0);
                            }, child:Text('ডাক্তার',style: TextStyle(
                              color: _selectedIndex ==3 ? Colors.green:Colors.white,
                              fontSize:20,
                              fontWeight: FontWeight.bold,
                            ),) ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: MouseRegion(
                            onHover:(_) => _onHover(true),
                            onExit: (event) => _onHover(false),
                            child: TextButton(onPressed: (){
                              _onItemTapped(4);
                              _jump0.jumpTo(0);
                            }, child:Text('চাষ প্ল্যান',style: TextStyle(
                              color: _selectedIndex ==4 ? Colors.green:Colors.white,
                              fontSize:20,
                              fontWeight: FontWeight.bold,
                            ),) ),
                          ),
                        ),






                      ],
                    ),
                  ),



                Expanded(
                  child: SingleChildScrollView(
                      controller: _jump0,
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: [
                          _pages[_selectedIndex],
                          Container(
                            child: Image.asset('assets/fotter.png'),
                          ),

                          //bottom header 01
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.black
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(30.0),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Exclusive',style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 20
                                          ),),

                                          SizedBox(height:20,),
                                          Text('AI-Powered Solutions ',style: TextStyle(
                                            color: Colors.white,
                                            // fontWeight: FontWeight.bold
                                          ),),
                                          SizedBox(height: 10,),
                                          Text('Multi-Platform Support ',style: TextStyle(
                                            color: Colors.white,

                                          ),),
                                          SizedBox(height: 10,),

                                          SizedBox(height: 10,),
                                          Text('24/7 Customer Support',style: TextStyle(
                                            color: Colors.white,

                                          ),),


                                        ],
                                      ),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Support',style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18
                                          ),),
                                          SizedBox(height:20,),

                                          Text('320 Kawlar-Ashiyan City Rd\nDhaka 1230, Dhaka, Bangladesh',style: TextStyle(
                                              color: Colors.white
                                          ),),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text('peartsoft@gmail.com',style: TextStyle(
                                              color: Colors.white
                                          ),),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text('+8801842103007',style: TextStyle(color: Colors.white),),





                                        ],
                                      ),

                                      if(Responsive.isDesktop(context))
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text('About',style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18
                                            ),),
                                            SizedBox(height:20,),
                                            InkWell(
                                              onTap: (){
                                                _onItemTapped(3);
                                              },
                                              child: Text('About Us',style: TextStyle(
                                                  color: Colors.white
                                              ),),
                                            ),
                                            InkWell(
                                              onTap: (){
                                                _onItemTapped(2);
                                              },
                                              child: Text('Projects',style: TextStyle(
                                                  color: Colors.white
                                              ),),
                                            ),
                                            InkWell(
                                              onTap: (){
                                                _onItemTapped(4);
                                              },
                                              child: Text('Blog',style: TextStyle(
                                                  color: Colors.white
                                              ),),
                                            ),
                                            Text('Awards',style: TextStyle(
                                                color: Colors.white
                                            ),),


                                          ],
                                        ),

                                      if(Responsive.isDesktop(context))
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text('Quick Link',style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18
                                            ),),
                                            SizedBox(height: 20,),
                                            InkWell(
                                              onTap: (){
                                                _onItemTapped(6);
                                              },
                                              child: Text('Privacy policy',style: TextStyle(
                                                color: Colors.white,
                                              ),),
                                            ),
                                            InkWell(
                                              onTap: (){

                                              },
                                              child: Text('Terms of use',style: TextStyle(
                                                  color: Colors.white
                                              ),),
                                            ),
                                            InkWell(
                                              onTap: (){

                                              },
                                              child: Text('Contact',style: TextStyle(
                                                  color: Colors.white
                                              ),),
                                            ),
                                            InkWell(
                                              onTap: (){

                                              },
                                              child: Text('Home',style: TextStyle(
                                                  color: Colors.white
                                              ),),
                                            ),

                                          ],
                                        ),
                                      if(Responsive.isDesktop(context))
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text('Follow Us ',style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18
                                            ),),
                                            SizedBox(height: 20,),



                                            Row(

                                              children: [
                                                Icon(Icons.facebook,color: Colors.white,size: 40,),
                                                SizedBox(width: 3,),
                                                CircleAvatar(
                                                  radius: 19,
                                                  backgroundImage: AssetImage('assets/linkdine.jpeg'),
                                                ),
                                                SizedBox(width: 3,),

                                                CircleAvatar(
                                                  radius: 19,
                                                  backgroundImage: AssetImage('assets/youtube.png'),
                                                ),
                                                SizedBox(width: 3,),
                                                CircleAvatar(
                                                  radius: 19,
                                                  backgroundImage: AssetImage('assets/facebook.jpeg',),
                                                ),



                                              ],
                                            )


                                          ],
                                        ),

                                    ],
                                  ),
                                  SizedBox(
                                    height: 100,
                                  ),
                                  Text('© All Rights Reserved 2022 - 2025 | Peart Soft',style: TextStyle(
                                      color: Colors.yellow
                                  ),),
                                ],
                              ),
                            ),
                          ),

                          // bottom header 02
                          // SizedBox(height: 0),
                          // Container(
                          //   decoration: BoxDecoration(
                          //       color: Colors.white10
                          //   ),
                          //   child: Column(
                          //     children: [
                          //       Row(
                          //         children: [
                          //           SizedBox(width: 30,),
                          //           CircleAvatar(
                          //             radius: 30,
                          //             backgroundColor: Colors.blue, // Set any color you'd like here
                          //             child: ClipOval(
                          //               child: Image.asset(
                          //                 'assets/facebook.jpeg',
                          //                 fit: BoxFit.cover,
                          //                 width: 100, // Match the diameter of CircleAvatar for a full fit
                          //                 height: 100,
                          //               ),
                          //             ),
                          //           ),
                          //           SizedBox(width: 20,),
                          //           CircleAvatar(
                          //             radius: 30,
                          //             backgroundColor: Colors.blue, // Set any color you'd like here
                          //             child: ClipOval(
                          //               child: Image.asset(
                          //                 'assets/github.jpg',
                          //                 fit: BoxFit.cover,
                          //                 width: 100, // Match the diameter of CircleAvatar for a full fit
                          //                 height: 100,
                          //               ),
                          //             ),
                          //           ),
                          //           SizedBox(width: 20,),
                          //           CircleAvatar(
                          //             radius: 30,
                          //             backgroundColor: Colors.blue, // Set any color you'd like here
                          //             child: ClipOval(
                          //               child: Image.asset(
                          //                 'assets/linkdine.jpeg',
                          //                 fit: BoxFit.cover,
                          //                 width: 100, // Match the diameter of CircleAvatar for a full fit
                          //                 height: 100,
                          //               ),
                          //             ),
                          //           ),
                          //           SizedBox(width: 20,),
                          //           CircleAvatar(
                          //             radius: 30,
                          //             backgroundColor: Colors.blue, // Set any color you'd like here
                          //             child: ClipOval(
                          //               child: Image.asset(
                          //                 'assets/youtube.png',
                          //                 fit: BoxFit.cover,
                          //                 width: 100, // Match the diameter of CircleAvatar for a full fit
                          //                 height: 100,
                          //               ),
                          //             ),
                          //           ),
                          //           Spacer(),
                          //           if(Responsive.isDesktop(context))
                          //             Padding(
                          //               padding: const EdgeInsets.only(right: 20.0),
                          //               child: Text('© All Rights Reserved 2022 - 2024 | Peart Soft',style: TextStyle(
                          //                   color: Colors.yellow
                          //               ),),
                          //             )
                          //         ],
                          //       ),
                          //       if(Responsive.isMobile(context))
                          //         Center(
                          //           child: Padding(
                          //             padding: const EdgeInsets.only(right: 0.0,top: 10,bottom: 10),
                          //             child: Text('© All Rights Reserved 2022 - 2024 \n Peart Soft',style: TextStyle(
                          //                 color: Colors.yellow
                          //             ),),
                          //           ),
                          //         )
                          //     ],
                          //   ),
                          // )
                        ],
                      )),
                ),
              ],
            ),
          ),
        ),
      ),

    );
  }

//topsheet
  void showTopSheet(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Dismiss",
      pageBuilder: (context, _, __) =>
          Align(
            alignment: Alignment.topCenter,
            child: Material(
              color: Colors.transparent,
              child: SafeArea(
                child: Container(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width/1.5,

                  decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.only(
                          bottomLeft:Radius.circular(50),
                          bottomRight: Radius.circular(50)
                      )
                  ),
                  height: MediaQuery.of(context).size.height/2,
                  padding: EdgeInsets.all(16),

                  child: Center(
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.start,
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                            onTap: (){
                              _onItemTapped(0);
                              _jump0.jumpTo(0);
                              Navigator.pop(context);
                            },
                            child: Text("Home", style: TextStyle(color:Colors.black87,fontWeight: FontWeight.bold,fontSize: 20))),
                        SizedBox(height: 10),
                        InkWell(
                            onTap: (){
                              _onItemTapped(1);
                              _jump0.jumpTo(0);
                              Navigator.pop(context);
                            },
                            child: Text("Services", style: TextStyle(color:Colors.black87,fontWeight: FontWeight.bold,fontSize: 20))),
                        SizedBox(height: 10),
                        InkWell(
                            onTap: (){
                              _onItemTapped(2);
                              _jump0.jumpTo(0);
                              Navigator.pop(context);
                            },
                            child: Text("Product", style: TextStyle(color:Colors.black87,fontWeight: FontWeight.bold,fontSize: 20))),

                        SizedBox(height: 10),
                        InkWell(
                            onTap: (){
                              _onItemTapped(3);
                              _jump0.jumpTo(0);
                              Navigator.pop(context);

                            },
                            child: Text("About Us", style: TextStyle(color:Colors.black87,fontWeight: FontWeight.bold,fontSize: 20))),

                        SizedBox(height: 10),
                        InkWell(
                            onTap: (){
                              _onItemTapped(4);
                              _jump0.jumpTo(0);
                              Navigator.pop(context);

                            },
                            child: Text("Blog", style: TextStyle(color:Colors.black87,fontWeight: FontWeight.bold,fontSize: 20))),

                        SizedBox(height: 10),

                        InkWell(
                            onTap: (){
                              _onItemTapped(5);
                              _jump0.jumpTo(0);
                              Navigator.pop(context);

                            },
                            child: Text("Contact", style: TextStyle(color:Colors.black87,fontWeight: FontWeight.bold,fontSize: 20))),

                        SizedBox(height: 10),





                        // InkWell(
                        //     onTap: (){
                        //       _onItemTapped(4);
                        //       Navigator.pop(context);
                        //     },
                        //     child: Text("Say Hello", style: TextStyle(color:Colors.black87,fontWeight: FontWeight.bold,fontSize: 20))),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      transitionDuration: Duration(milliseconds: 300),
      transitionBuilder: (_, anim, __, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: Offset(0, -1), // Start off-screen from the top
            end: Offset(0, 0), // Slide down to original position
          ).animate(anim),
          child: child,
        );
      },
    );
  }
}