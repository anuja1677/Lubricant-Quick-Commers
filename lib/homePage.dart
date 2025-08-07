import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quickcommers/loginpage.dart';

class Homepage extends StatefulWidget {
  final String? userId;
  const Homepage({super.key, this.userId});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // FirebaseAuth auth = FirebaseAuth.instance;
  String userName = '';
  
  void fetchData() async {
    var userData = await FirebaseFirestore.instance.collection("Users").doc(widget.userId).get();
    var data = userData.data() as Map<String, dynamic>;
    setState(() {
      userName = data["u_name"];
      print(userName);
    });
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundColor: Colors.amber,
            ),
            const SizedBox(width: 10),
            Text("${userName}"),
            SizedBox(width: 20,),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginpage()));
            }, child: Text("login"))
          ],
          
        ),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(),
          ),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircleAvatar(
                          radius:40,
                          backgroundColor: Colors.red,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          
        ],
      ),
    );
  }
}
