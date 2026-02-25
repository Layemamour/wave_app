import 'package:flutter/material.dart';

class Menu {

  IconData icon;
  String title;
  Color color;

  Menu(
      {
        required this.icon,
        required this.title,
        required this.color
      }
      );
  static List<Menu> menuList=[
    Menu(icon: Icons.person, title: 'Transfert', color: Colors.blue.shade900),
    Menu(icon: Icons.shopping_cart, title: 'Paiement', color: Colors.orangeAccent),
    Menu(icon: Icons.phone_android_outlined, title: 'Crédit', color: Colors.blue),
    Menu(icon: Icons.account_balance, title: 'Banque', color: Colors.red),
    Menu(icon: Icons.credit_card, title: 'Crédit', color: Colors.purple),
    Menu(icon: Icons.card_giftcard, title: 'Cadeau', color: Colors.green),
    Menu(icon: Icons.lock, title: 'Coffre', color: Colors.pink),
    Menu(icon: Icons.bus_alert_outlined, title: 'Transport', color: Colors.orange),
  ];
}