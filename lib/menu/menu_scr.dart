import 'package:flutter/material.dart';
import 'package:tiie/menu/menu_card.dart';

class MenuScr extends StatelessWidget {
  const MenuScr({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        bottom: false,
        child: ListView(
          children: [
            MenuCardItem(name: "Coffee", price: 250, icon: Icons.chat),
            MenuCardItem(
              name: 'Samosa',
              price: 70,
              icon: Icons.safety_check_outlined,
            ),
            MenuCardItem(name: 'Chai', price: 100, icon: Icons.local_drink),
            MenuCardItem(name: 'Sandwich', price: 200, icon: Icons.square),
            MenuCardItem(
              name: 'Cold Drink',
              price: 80,
              icon: Icons.local_drink,
            ),
            MenuCardItem(
              name: 'Samosa',
              price: 70,
              icon: Icons.safety_check_outlined,
            ),
            MenuCardItem(name: 'Chai', price: 100, icon: Icons.local_drink),
            MenuCardItem(name: 'Sandwich', price: 200, icon: Icons.square),
            MenuCardItem(
              name: 'Cold Drink',
              price: 80,
              icon: Icons.local_drink,
            ),
            MenuCardItem(
              name: 'Samosa',
              price: 70,
              icon: Icons.safety_check_outlined,
            ),
            MenuCardItem(name: 'Chai', price: 100, icon: Icons.local_drink),
            MenuCardItem(name: 'Sandwich', price: 200, icon: Icons.square),
            MenuCardItem(
              name: 'Cold Drink',
              price: 80,
              icon: Icons.local_drink,
            ),
            MenuCardItem(
              name: 'Cold Drink',
              price: 80,
              icon: Icons.local_drink,
            ),
            MenuCardItem(
              name: 'Samosa',
              price: 70,
              icon: Icons.safety_check_outlined,
            ),
            MenuCardItem(name: 'Chai', price: 100, icon: Icons.local_drink),
            MenuCardItem(name: 'Sandwich', price: 200, icon: Icons.square),
            MenuCardItem(
              name: 'Cold Drink',
              price: 80,
              icon: Icons.local_drink,
            ),
            MenuCardItem(
              name: 'Samosa',
              price: 70,
              icon: Icons.safety_check_outlined,
            ),
            MenuCardItem(name: 'Chai', price: 100, icon: Icons.local_drink),
            MenuCardItem(name: 'Sandwich', price: 200, icon: Icons.square),
            MenuCardItem(
              name: 'Cold Drink',
              price: 80,
              icon: Icons.local_drink,
            ),
            MenuCardItem(
              name: 'Cold Drink',
              price: 80,
              icon: Icons.local_drink,
            ),
            MenuCardItem(
              name: 'Samosa',
              price: 70,
              icon: Icons.safety_check_outlined,
            ),
            MenuCardItem(name: 'Chai', price: 100, icon: Icons.local_drink),
            MenuCardItem(name: 'Sandwich', price: 200, icon: Icons.square),
            MenuCardItem(
              name: 'Cold Drink',
              price: 80,
              icon: Icons.local_drink,
            ),
            MenuCardItem(
              name: 'Samosa',
              price: 70,
              icon: Icons.safety_check_outlined,
            ),
            MenuCardItem(name: 'Chai', price: 100, icon: Icons.local_drink),
            MenuCardItem(name: 'Sandwich', price: 200, icon: Icons.square),
            MenuCardItem(
              name: 'Cold Drink',
              price: 80,
              icon: Icons.local_drink,
            ),
          ],
        ),
      ),
    );
  }
}
