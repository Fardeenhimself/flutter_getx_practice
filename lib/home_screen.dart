import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_practice/counter_controller.dart';
import 'package:getx_practice/next_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // counter
    final CounterController counterController = Get.put(CounterController());
    // get snackbar
    void snackBar() {
      Get.snackbar(
        'Hello',
        'I am Get Snackbar',
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    // get dialog
    void dialog() {
      Get.defaultDialog(
        title: 'Hello',
        content: Text('I am Get dialog'),
        backgroundColor: Colors.red,
        cancel: TextButton(onPressed: () {}, child: Text('Cancel')),
        confirm: ElevatedButton(onPressed: () {}, child: Text('Confirm')),
      );
    }

    // get route
    void goToNextScreen() {
      Get.to(NextScreen());
    }

    return Scaffold(
      appBar: AppBar(title: Text('GetX Practice')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GetBuilder<CounterController>(
              builder: (controller) => Text(
                'Count: ${counterController.count} ',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                counterController.increment();
              },
              child: Text('Count'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: snackBar, child: Text('Get Snackbar')),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: dialog, child: Text('Get Dialog')),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: goToNextScreen,
              child: Text('Go To Next Screen'),
            ),
          ],
        ),
      ),
    );
  }
}
