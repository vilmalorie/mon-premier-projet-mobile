import 'package:flutter/material.dart';

void main() => runApp(MonAppli()); 

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Magazine Infos',
      home: pageAccueil()
    );
  }
}

class pageAccueil extends StatelessWidget {
  const pageAccueil({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("Magazine Infos",
        style: TextStyle(
          color: Colors.white,
        )),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
          color: Colors.white,
      ),
      actions:[
        IconButton(
          icon:const Icon(Icons.search) ,
          onPressed: (){},
          color: Colors.white,
          ),
      ]
      ),

      body: const Center(
        child: Image(image: AssetImage('assets/images/magazine2.jpg') ,),
        ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Tu as cliqué dessus');
        },
        backgroundColor: Colors.pink,
        child: const Text('click'),
      ),
    );

  }
}