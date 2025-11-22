import 'package:counter_getx/controller/counter_controller.dart';
import 'package:counter_getx/screens/second_screen.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  
  final controller = Get.put(CounterController());
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home screen"),
         centerTitle: true,
         ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text( 
              "The counter value ",
              style: TextStyle(color: Colors.black, fontSize: 25),
            ),
            Obx(()=> Text("${controller.count}",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            )
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: ()=>controller.increement(),
               child: Text('Add'),
               ),
                ElevatedButton(
                  onPressed: () => controller.decreement(),
                  child: Text('Remove'),
                ),
                ElevatedButton(
                  onPressed: () => controller.reset(),
                  child: Text('Reset'),
                )
            ],
            ),
            Padding(
              padding:  EdgeInsets.only(left: 50.0,right: 50.0,),
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: ()=>Get.showSnackbar(
                    GetSnackBar(
                    title: 'Getx SnackBar',
                    message: 'Demo',
                    duration: Duration(seconds: 3),
                    backgroundColor: Colors.grey,
                     // barBlur: 5,
                      snackPosition: SnackPosition.top,
                  )),
                    child: Text('SnackBar'),
                  ),
                  Spacer(),
                  ElevatedButton(
                    onPressed: () => Get.defaultDialog(
                      title: 'GetX Alert',
                      middleText: 'GetX alert demo',
                      textCancel: 'CANCEL',
                    //  cancelTextColor: Colors.black12,
                      backgroundColor: Colors.white,
                    ),
                    child: Text(' Alert'),
                  ),
                ],
              ),
            ),
              
            ElevatedButton(
              onPressed: ()=>Get.to(()=>SecondScreen()),
               child: Text('Second Screen'),
               ),
          ],
        ),
      ),
    );
  }
}
