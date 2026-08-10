import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final conversations = const [
    {
      'name': 'Awa Traoré',
      'message': 'Salut, ça va ?',
      'time': '14:32',
      'avatar': 'A',
    },
    {
      'name': 'Moussa',
      'message': 'On se retrouve demain',
      'time': '13:45',
      'avatar': 'M',
    },
    {
      'name': 'Fatou',
      'message': 'Merci beaucoup !',
      'time': '11:20',
      'avatar': 'F',
    },
    {'name': 'Ibrahim', 'message': 'À bientôt', 'time': 'Hier', 'avatar': 'I'},
    {
      'name': 'Mariam',
      'message': 'Tu es disponible ce soir ?',
      'time': '10:15',
      'avatar': 'M',
    },
    {
      'name': 'Oumar',
      'message': 'Demain on a un cours de sport ?',
      'time': 'Hier',
      'avatar': 'O',
    },
    {
      'name': 'Awa Traoré',
      'message': 'Salut, ça va ?',
      'time': '14:32',
      'avatar': 'A',
    },
    {
      'name': 'Moussa',
      'message': 'On se retrouve demain',
      'time': '13:45',
      'avatar': 'M',
    },
    {
      'name': 'Fatou',
      'message': 'Merci beaucoup !',
      'time': '11:20',
      'avatar': 'F',
    },
    {'name': 'Ibrahim', 'message': 'À bientôt', 'time': 'Hier', 'avatar': 'I'},
    {
      'name': 'Mariam',
      'message': 'Tu es disponible ce soir ?',
      'time': '10:15',
      'avatar': 'M',
    },
    {
      'name': 'Oumar',
      'message': 'Demain on a un cours de sport ?',
      'time': 'Hier',
      'avatar': 'O',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ChatFlow')),

      body: ListView.builder(
        itemCount: conversations.length,

        itemBuilder: (context, index) {
          final conversation = conversations[index];

          return ListTile(
            leading: CircleAvatar(child: Text(conversation['avatar']!)),

            title: Text(conversation['name']!),

            subtitle: Text(conversation['message']!),

            trailing: Text(conversation['time']!),

            onTap: () {
              // Nous ajouterons la page de discussion ici
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.chat),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Discussions'),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
