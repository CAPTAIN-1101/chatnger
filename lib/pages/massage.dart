import 'package:flutter/material.dart';

class Massage extends StatefulWidget {
  @override
  State<Massage> createState() => MassageState();
}

class MassageState extends State<Massage> {
  // Dummy user list
  final List<Map<String, String>> users = [
    {"name": "John Doe", "message": "Hey! How are you?"},
    {"name": "Emma Watson", "message": "Let’s catch up tomorrow."},
    {"name": "Chris Evans", "message": "Project update needed."},
    {"name": "Scarlett", "message": "See you soon!"},
    {"name": "Robert", "message": "Meeting at 6 PM."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),

      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, i) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              child: Text(
                users[i]['name']![0], // first letter of name
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(users[i]['name']!),
            subtitle: Text(users[i]['message']!),
            //trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to chat screen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatScreen(userName: users[i]['name']!),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// Simple Chat Screen
class ChatScreen extends StatelessWidget {
  final String userName;

  const ChatScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    TextEditingController messageController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text("Chat with $userName")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(10),
              children: const [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Chip(label: Text("Hello 👋")),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Chip(label: Text("Hi, how are you?")),
                ),
              ],
            ),
          ),
          // Message Input
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.blue),
                  onPressed: () {
                    print("Message sent: ${messageController.text}");
                    messageController.clear();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
