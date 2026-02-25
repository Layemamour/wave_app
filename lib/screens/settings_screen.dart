import 'package:flutter/material.dart';
import 'package:wave_app/screens/plafond_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(title: Text('Paramètres')),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Text(
              'Compte',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.grey[900],
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.0),
                boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6, offset: Offset(0,2))],
              ),
              child: ListTile(
                leading: Icon(Icons.account_balance, color: Colors.black),
                title: Text('Ajouter un autre compte'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),
          ),
         

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Text(
              'Partager',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.grey[900],
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.0),
                boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6, offset: Offset(0,2))],
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.share, color: Colors.black),
                    title: Text('Inviter un ami à rejoindre Wave'),
                  ),
                 
                  ListTile(
                    leading: Icon(Icons.card_giftcard, color: Colors.black),
                    title: Text('Utiliser le code promotionnel'),
                  ),
                ],
              ),
            ),
          ),
         

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Text(
              'Support',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.grey[900],
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.0),
                boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6, offset: Offset(0,2))],
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.support_agent, color: Colors.black),
                    title: Text('Contacter le service client'),
                  ),
                  Divider(height: 1, thickness: 1, color: Colors.grey[200]),
                  ListTile(
                    leading: Icon(Icons.request_page, color: Colors.black),
                    title: Text('Vérifier votre plafond'),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => PlafondScreen()),
                      );
                    },
                  ),
                 
                  ListTile(
                    leading: Icon(Icons.location_on, color: Colors.black),
                    title: Text('Trouver les agents à proximité'),
                  ),
                ],
              ),
            ),
          ),
         

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Text(
              'Sécurité',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.grey[900],
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.0),
                boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6, offset: Offset(0,2))],
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.devices, color: Colors.black),
                    title: Text('Vos appareils connectés'),
                  ),
                 
                  ListTile(
                    leading: Icon(Icons.lock, color: Colors.black),
                    title: Text('Modifier votre code secret'),
                  ),
                ],
              ),  
            ),
          ),
          SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.0),
                boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6, offset: Offset(0,2))],
              ),
              child: ListTile(
                leading: Icon(Icons.logout, color: Colors.black),
                title: Text('Se déconnecter', style: TextStyle(color: Colors.black)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
