// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:untitled1/main.dart';

void main() {
  List<int> nums = [12, 35, 1, 10, 34, 1];

  for(int i =0;i<=nums.length;i++){
    int temp = 0;
    if(nums[i]>temp){
      temp=nums[i];
      i++;
    }
  }
}