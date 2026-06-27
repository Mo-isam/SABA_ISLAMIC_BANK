import 'package:flutter/material.dart';

class DialogControllers {
  // تعريف المتحكمات
  final List<TextEditingController> controllers = [];



  TextEditingController addNewController() {
    controllers.add(TextEditingController());
    return controllers.last;
  }

  void display() {
    for (var i in controllers) {
      print(i.text);
    }
  }
  // دالة لتنظيف الذاكرة (مهمة جداً)
  void dispose() {
    int l = 0;
    for (var i in controllers) {
      i.dispose();
      print(++l);
    }
    print("تم تنظيف الذاكرة للمتحكمات");
  }
}
