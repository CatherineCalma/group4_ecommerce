import 'package:flutter/material.dart';
import 'package:group4_ecommerce/auth/signin.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.pink,
          centerTitle: true,
          title: Text('Sign Up', style: TextStyle(color: Colors.white)),
          automaticallyImplyLeading: false,
          leading: IconButton(
            onPressed: (){
              Navigator.push(context
              , MaterialPageRoute(builder: (context) => Signin()));
            },
            icon: Icon(Icons.arrow_back_ios),),
        ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [

            // LOGO
            SizedBox(height: 67,),
            Image.asset(
              'assets/logo/jose.gab.png',
              height: 200,
              width: 300,
            ),

            //Text
            SizedBox(height: 10,),
            Text('Sign Up for Free Brainrot!!!',
            style: TextStyle(
              fontSize: 38,
              color: const Color.fromARGB(255, 224, 124, 158),
              fontWeight: FontWeight.bold
            ),
            ),


            //text field
            SizedBox(height: 25,),
            Padding(
              padding:EdgeInsetsGeometry.symmetric(horizontal: 45),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'First Name',
                  hintText: 'Enter your First Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  )
                ),
              ),
            ) ,

            SizedBox(height: 20,),
            Padding(
              padding:EdgeInsetsGeometry.symmetric(horizontal: 45),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Last Name',
                  hintText: 'Enter your Last Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  )
                ),
              ),
            ) ,

            SizedBox(height: 20,),
            Padding(
              padding:EdgeInsetsGeometry.symmetric(horizontal: 45),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'Create your Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  )
                ),
              ),
            ) ,

            SizedBox(height: 20,),
            Padding(
              padding:EdgeInsetsGeometry.symmetric(horizontal: 45),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'Create your Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  )
                ),
              ),
            ) ,
            
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.blue,
              ),
              onPressed: () { },
              child: Text('TextButton'),
            ),

            // LOGO
            SizedBox(height: 5,),
            Image.asset(
              'assets/logo/fit.gab.png',
              height: 200,
              width: 300,
            ),



            
            
          ]
        ),
      ),
    ));
  }
}