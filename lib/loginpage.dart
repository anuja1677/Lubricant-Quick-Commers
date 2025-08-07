import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:quickcommers/homePage.dart';
// import 'package:shared_preferences/shared_preferences.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passcontroller = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;

  void  UserLogin()async{
       UserCredential loggedUser = await auth.signInWithEmailAndPassword(email: emailcontroller.text, password: passcontroller.text);
       Navigator.push(context, MaterialPageRoute(builder: (context)=>Homepage(userId: loggedUser.user!.uid,)));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: Center(
        child: Container(
          width: 500,
          height: 500,
          decoration: BoxDecoration(
            border: Border.all(width: 1),
            borderRadius: BorderRadius.circular(20)
          ),
          child: Column(
            children: [
              Text("Signup",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: namecontroller,
                  decoration: InputDecoration(
                    label: Text("Enter a name"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: emailcontroller,
                  decoration: InputDecoration(
                    label: Text("Enter a email"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: passcontroller,
                  decoration: InputDecoration(
                    label: Text("Enter a password"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: (){
                  UserLogin();
                }, child: Text("Login")),
              )
            ],
          ),
        ),
      ),
    );
  }
}