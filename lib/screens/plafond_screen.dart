import 'package:flutter/material.dart';

class PlafondScreen extends StatelessWidget {
  const PlafondScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(title: Text('Plafonds Actuels')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Solde maximum de votre compte', style: TextStyle(fontSize: 16, color: Colors.grey[900], fontWeight: FontWeight.w500)),
                      Text('2 000 000 F', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey[900])),
                    ],
                  ),
                  Divider(height: 28, thickness: 1, color: Colors.grey[200]),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Cumul mensuel maximum', style: TextStyle(fontSize: 16, color: Colors.grey[900], fontWeight: FontWeight.w500)),
                      Text('10 000 000 F', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey[900])),
                    ],
                  ),
                  Divider(height: 28, thickness: 1, color: Colors.grey[200]),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Cumul février restant autorisé', style: TextStyle(fontSize: 16, color: Colors.grey[900], fontWeight: FontWeight.w500)),
                      Text('9 929 500 F', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey[900])),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    
  }
}