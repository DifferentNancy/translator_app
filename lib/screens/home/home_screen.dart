import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';

/// Home screen UI.
class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Home')));
}
