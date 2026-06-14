import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'forget_password.dart';
import 'sign_up.dart';
import 'dashboard.dart';
import 'auth_services.dart';


class Login extends StatelessWidget {
  Login({super.key});

  String email = "";
  String password = "";
  bool incorrect = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 4, 22, 58),
      appBar: AppBar
    
      (title: Text("Login Page", style: TextStyle(color: const Color.fromARGB(255, 4, 48, 83)))),
      

      body: Column(
        children: [
          Icon(Icons.campaign, color: Colors.white, size: 100,),
         
          Text("WELCOME TO DIGITAL MARKETING BLUEPRINT", style: TextStyle(color: Colors.white)),
          SizedBox(height: 50),
          Text("Login To Continue", style: TextStyle(color: Colors.white)),
          SizedBox(height: 100),
          Text("Email:", style: TextStyle(color: Colors.white)),
          
          TextFormField(
             style: TextStyle(color: Colors.white), 
            textAlign: TextAlign.center,
            
            onChanged: (value) {
              email = value;
            },
          ),
          
          SizedBox(height: 10),
          Text("Password:", style: TextStyle(color: Colors.white)),
          TextFormField(
            style: TextStyle(color: Colors.white), 
            textAlign: TextAlign.center,
           
            obscureText: true,
            onChanged: (value) {
              password = value;
            },
          ),
          SizedBox(height: 20),
          Visibility(
            visible: incorrect,
            child: Text(
              "Incorrect login details",
              style: TextStyle(color: Colors.red),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              print(email);
              print(password);
              try {
                authServices.value.signIn(
                  
                  emailAddress: email,
                  userpassword: password,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Dashboard()),
                );
              } on FirebaseAuthException catch (e) {
                print(e.message);
              }
            },
            child: Text("Submit", style: TextStyle(color: const Color.fromARGB(255, 7, 40, 66))),
          ),

          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ForgetPassword()),
              );
            },
            child: Text("Forget password", style: TextStyle(color:const Color.fromARGB(255, 7, 40, 66))),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignUp()),
              );
            },
            child: Text("Sign up", style: TextStyle(color:const Color.fromARGB(255, 7, 40, 66))),
          ),
        ],
      ),
    );
  }
}