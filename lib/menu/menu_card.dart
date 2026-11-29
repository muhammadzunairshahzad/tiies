import 'package:flutter/material.dart';

class MenuCardItem extends StatelessWidget {
  final String name;
  final int price;
  final IconData icon;
  const MenuCardItem({
    super.key,
    required this.name,
    required this.price,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$price"),
      ),
    );
  }
}
