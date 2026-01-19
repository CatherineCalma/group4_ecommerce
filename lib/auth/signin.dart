import 'package:flutter/material.dart';
import 'package:group4_ecommerce/auth/signup.dart';
import 'package:group4_ecommerce/screens/bottom_nav.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void showMessage(Color color, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
      ),
    );
  }

  void checkInput() {
    if (usernameController.text.isEmpty ||
        passwordController.text.isEmpty) {
      showMessage(Colors.red, "Please fill in all fields");
    } else if (usernameController.text != "111") {
      showMessage(Colors.red, "Invalid Username");
    } else if (passwordController.text != "111") {
      showMessage(Colors.red, "Invalid Password");
    } else {
      showMessage(Colors.green, "Login Successfully!");

      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const BottomNav()),
        );
      });
    }
  }

  


  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [

            // LOGO
            SizedBox(height: 67,),
            Image.asset(
              'assets/logo/logo.brainrot.png',
              height: 300,
              width: 300,
            ),

            //Text
            // SizedBox(height: 10,),
            Text('Welcome to Brainrot!!!',
            style: TextStyle(
              fontSize: 38,
              color: const Color.fromARGB(255, 224, 124, 158),
              fontWeight: FontWeight.bold
            ),
            ),

              const SizedBox(height:35 ),


            // USERNAME
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 46),
              child: TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // PASSWORD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 46),
              child: TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(255, 240, 128, 212),
                  ),
                  onPressed: checkInput,
                  child: const Text('Sign In'),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(255, 240, 128, 212),
                  ),
                  onPressed: (){
                    Navigator.push
                    (context, 
                    MaterialPageRoute(builder: (context) => Signup()),);
                  },
                    child: const Text('Sign Up'),
                ),
              ],
            ),

            
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 30),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(color: Colors.grey[300], thickness: 3),
                    ),
                    Text(
                      'or login in with',
                      style: TextStyle(color: Colors.grey),
                    ),
                    Expanded(
                      child: Divider(color: Colors.grey[300], thickness: 3),
                    ),
                  ],
                ),
              ),

               Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      'assets/logo/logo.brainrot.png',
                      width: 60,
                      height: 60,
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      'assets/logo/logo.brainrot.png',
                      fit: BoxFit.contain,
                      width: 60,
                      height: 60,
                    ),
                  ),
                ],
              ),

          ],
        ),
      ),
    );
  }
}
