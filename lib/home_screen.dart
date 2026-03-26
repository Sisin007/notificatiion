import 'package:flutter/material.dart';
import 'package:notification/notification_screen.dart';
import 'package:notification/notification_services.dart';

class HomeScreen extends StatefulWidget {
  
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final NotificationServices _service=NotificationServices();
    @override

  void initState() {
    super.initState();
    _service.init(); 
  }
  @override
  Widget build(BuildContext context) {
    
    
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {

            Navigator.push(context, MaterialPageRoute(builder: (context)=> NotificationScreen()));
          },
          child: Text("View Notifications"),
        ),
      ),
    );
  }
}
