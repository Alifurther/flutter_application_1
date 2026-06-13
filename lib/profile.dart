

import 'package:flutter/material.dart';
import 'package:flutter_application_1/deleteaccount.dart';
import 'package:flutter_application_1/login.dart';
import 'auth_services.dart';
import 'updatepassword.dart';
import 'updateusername.dart';



class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Column(
        children: [
          Card(child: ListTile(title: Text("Full Name:"))),
          Card(child: ListTile(title: Text("Email:"))),
          Card(child: ListTile(title: Text("Phone Number:"))),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              authServices.value.signout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => Login()),
                (route) => false,
              );
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => Login()),
              // );
            },
            child: Text("Logout"),
          ),
          ElevatedButton(onPressed: (){

            Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePassWord()),);},
         
          child: const Text("Update Password"),),
        
          SizedBox(height: 5),
          

             ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => ChangeUsername()),);},
         
          child: const Text("Change Username"),),
          
          
             ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => ChangeUsername()),);},
         
          child: const Text("Change Username")),
           SizedBox(height: 5),
           


             ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => Deleteaccount()),);},
         
          child: const Text(("Delete Account")),
           
             ),
          
        ],
      ),
    );
  }
}