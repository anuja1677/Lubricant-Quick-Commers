import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quickcommers/homePage.dart';
import 'package:quickcommers/loginpage.dart';


class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passcontroller = TextEditingController();
  TextEditingController namecontroller = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;

  void Usersignup()async{
    try {
      UserCredential user = await auth.createUserWithEmailAndPassword(
        email:emailcontroller.text,
        password : passcontroller.text);
      FirebaseFirestore.instance.collection("Users").doc(user.user!.uid).set({
        "u_name" : namecontroller.text,
        "email": emailcontroller.text, 
      });
      namecontroller.clear();
      emailcontroller.clear();
      passcontroller.clear();
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Homepage(userId: user.user!.uid,)));
    } catch (e) {
      print("error is occured $e");
    }
    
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
                  Usersignup();
                  
                }, child: Text("Signup")),
              ),
              Text("if you have already account"),
              ElevatedButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginpage()));
              }, child: Text("Login")),

              // ElevatedButton(onPressed: ()=> Navigator.push(context,MaterialPageRoute(builder: (context)=>Loginpage())), child: Text("Login"))
            ],
          ),
        ),
      ),
    );
  }
}