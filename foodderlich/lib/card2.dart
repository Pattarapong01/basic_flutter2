import 'package:flutter/material.dart';

class card2 extends StatelessWidget {
  const card2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Container(
          width: 350,
          height: 450,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: const DecorationImage(
              image: AssetImage('assets/image/smoothie.jpeg'), 
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: AuthorCard(),
              ),
              const Positioned(
                bottom: 100,
                left: 20,
                child: RotatedBox(
                  quarterTurns: 3,
                  child: Text(
                    'Smoothies',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color.fromARGB(221, 0, 0, 0)),
                  ),
                ),
              ),
              const Positioned(
                bottom: 20,
                right: 20,
                child: Text(
                  'Recipe',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color.fromARGB(221, 0, 0, 0)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthorCard extends StatelessWidget {
  const AuthorCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage('assets/image/batman.jpg'),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'Mike Katz',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    'Smoothie Connoisseur',
                    style: TextStyle(color: Color.fromARGB(255, 0, 0, 0), fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.grey),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}