import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fullauth/authservice.dart';

class ContentScreen extends StatefulWidget{
  @override
  State<ContentScreen> createState() => _ContentScreen();

}

class _ContentScreen extends State<ContentScreen>
{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body: Container(
       width: double.infinity,
       child: Padding(
         padding: const EdgeInsets.only(left: 40,right: 40,top: 120),
         child: Center(
           child: OutlinedButton(onPressed: (){
             authServices.value.signOut();
           },
               style: OutlinedButton.styleFrom(
                 minimumSize: Size(150, 45),
                     backgroundColor: Colors.grey.shade100
               ),

                child: Text('Logout',style: TextStyle(color: Colors.black),))
         ),
       ),
     ),

   );
  }

}