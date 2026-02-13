import 'package:flutter/material.dart';
import 'package:foodderlich/foodderlich_theme.dart';

class card1 extends StatelessWidget {
  const card1({super.key});

  final String catagory = 'Edit\'s Chocie';
  final String title = 'The Art of Dough';
  final String description = 'Learn to make the perfect bread.';
  final String chef = 'Ray Wenderlich';
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
          padding: const EdgeInsets.all(16.0),
          constraints: const BoxConstraints.expand(
            width: 350,
            height: 450,
          ) ,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/image/mag.jpg'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(10.0),
            ),
            ),
      child: Stack(
        children: [
          Text(
            catagory,
            style: FooderlichTheme.darkTextTheme.bodyLarge,
            ),
            Positioned(
              top: 20.0,
              child: Text(title, style: FooderlichTheme.darkTextTheme.titleLarge),
              ),
            Positioned(
              bottom: 30.0,
              right: 0,
              child: Text(description, style: FooderlichTheme.darkTextTheme.bodyLarge),
            ),
            Positioned(
              bottom: 10.0,
              right: 0,
              child: Text(chef, style: FooderlichTheme.darkTextTheme.bodyLarge),
            ),
        ],
       ),
      ),
    );
  }
}