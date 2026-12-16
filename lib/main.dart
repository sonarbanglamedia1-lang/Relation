import 'package:flutter/material.dart';

void main() { runApp(RelationApp()); }

class RelationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Relation',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> chats = ['Ajijur', 'Friend 1', 'Friend 2'];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Relation'),
          bottom: TabBar(tabs: [
            Tab(text: 'Message'),
            Tab(text: 'Calling'),
            Tab(text: 'Files'),
          ]),
        ),
        body: TabBarView(children: [
          ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(child: Text(chats[index][0])),
                title: Text(chats[index]),
                subtitle: Text('Tap to chat'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatPage(name: chats[index]),
                    ),
                  );
                },
              );
            },
          ),
          Center(child: Text('Calling - Coming Soon')),
          Center(child: Text('File Transfer - Coming Soon')),
        ]),
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  final String name;
  ChatPage({required this.name});
  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  List<String> messages = ['Hi!', 'Hello, Relation App'];
  TextEditingController controller = TextEditingController();

  void sendMessage() {
    if (controller.text.isNotEmpty) {
      setState(() {
        messages.add(controller.text);
        controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.name)),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    margin: EdgeInsets.all(8),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.teal[100],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(messages[index]),
                  ),
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(hintText: 'Type message...'),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send),
                onPressed: sendMessage,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
