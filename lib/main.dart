import 'package:flutter/material.dart';
import '../views/redacteur_interface.dart';

void main() => runApp(const MonApplication());

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp( 
      title:"Gestion des rédacteurs",
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.pink,
          title: const Text('Gestion des rédacteurs',
          style: TextStyle(
            color: Colors.white),
            ),
          centerTitle: true,
          
           leading: IconButton(icon: const Icon(Icons.menu),
             onPressed: () {},
             color: Colors.white,
            ),
            actions: [
            IconButton(
              icon: const Icon(Icons.search),
            onPressed: () {},
            color: Colors.white,
            ),  
          ],
          ),
          body: 
          RedacteurInterface(),
      ),
      );
    
  }
}