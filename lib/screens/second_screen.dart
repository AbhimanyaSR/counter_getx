import 'package:counter_getx/controller/counter_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

class SecondScreen extends StatelessWidget {
  SecondScreen({super.key});
  final CounterController controller= Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Screen'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
           // Text('reached second screen'),
          
            Column(
              children: [
                Text('Counter value from Home Screen'),
                Text('${controller.count}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 40,
            ),
            ),
              ],
            ),
            
              ElevatedButton(
              onPressed: () => Get.back(),
              child: Text('home screen'),
            ),
          ],
        ),
      ),
    );
  }
}
