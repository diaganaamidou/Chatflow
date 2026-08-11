import 'package:flutter/material.dart';
import 'package:chatflow/screen/chat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> conversations = [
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

  void _ajouterConversations() {
    setState(() {
      conversations.addAll([
        {
          'name': 'Nouvel Ami 1',
          'message': 'Message récent',
          'time': '15:00',
          'avatar': 'N',
        },
        {
          'name': 'Nouvel Ami 2',
          'message': 'On arrive !',
          'time': '15:05',
          'avatar': 'N',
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
        {
          'name': 'Nouvel Ami 2',
          'message': 'On arrive !',
          'time': '15:05',
          'avatar': 'N',
        },
        {
          'name': 'Awa Traoré',
          'message': 'Salut, ça va ?',
          'time': '14:32',
          'avatar': 'A',
        },
      ]);
    });
  }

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
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ChatScreen(contactName: conversation['name']!),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _ajouterConversations,
        child: const Icon(Icons.add),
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
