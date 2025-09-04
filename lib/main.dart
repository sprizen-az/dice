import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const Dice());
}
 class Dice extends StatefulWidget {
   const Dice({super.key});

   @override
   State<Dice> createState() => _DiceState();
 }

 class _DiceState extends State<Dice> {
  var leftdice=1;
  var rightdice=2;
   @override
   Widget build(BuildContext context) {
     return MaterialApp(
       home: Scaffold(
         backgroundColor: Colors.white70,
         appBar: AppBar(
           backgroundColor: Colors.cyanAccent,
           title: const Center(
             child: Text('DICE' , style: TextStyle(fontSize: 20,
                 fontWeight: FontWeight.bold,
                 fontFamily:'StoryScript' ),),
           ),
         ),
         body: GestureDetector(
           onTap: (){
             print('TAP');
             var random1 = Random().nextInt(5)+1;
             var random2 = Random().nextInt(5)+1;
             setState(() {
               leftdice=random1;
               rightdice=random2;
             });
           },
           child: Center(
             child: Row(
               children: [
                 Padding(padding: const EdgeInsets.all(2.0),
                   child: Container(
                       height: 200,
                       width: 200,
                       child: Image.asset('Images/DICE${leftdice}.png')),),
                 Padding(padding:const EdgeInsets.all(2.0),
                   child: Container(
                       height: 200,
                       width: 200,
                       child: Image.asset('Images/DICE${rightdice}.png')), ),

               ],
             ),
           ),
         ),
       ),
     );
   }
 }



