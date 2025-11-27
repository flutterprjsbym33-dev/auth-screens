import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fullauth/SignupPage.dart';

class HomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(padding: EdgeInsets.only(left: 20,right: 20,top: 20),
        child: Container(
          height: double.infinity,
          width: double.infinity,
          child: Column(
            children: [
              Container(
                child: Image.asset('assets/images/intro_logo.png',height: 400,),
              ),
              SizedBox(height: 45,),
              
              Text('Welcome to  digital Store  a \n Gateway to the Latest Tech',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black,fontSize: 28,fontWeight: FontWeight.bold,height: 1),),

              SizedBox(height: 20,),

              Text(
                '"Sign in to explore a wide range of\n'
                    'cutting-edge digital products tailored\n'
                    'just for you — the newest tech trends,\n'
                    'smart devices, and innovative solutions."',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[800], // use 800 or 900 (1000 doesn't exist)
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  height: 1.4, // better spacing between lines
                ),
              ),

              SizedBox(height: 40,),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: double.infinity,
                  child: OutlinedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SignupPage()));
                  },

                      style: OutlinedButton.styleFrom(
                        minimumSize: Size(150, 50),
                        backgroundColor: Color(0xFF6200EE),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)
                        )



                      ),
                      child: Text('Lets get started',
                      style: TextStyle(color: Colors.white,fontSize: 20),)),
                ),
              )



            ],
          ),
        ),),


      ),

    );
  }

}