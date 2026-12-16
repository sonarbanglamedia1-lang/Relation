import 'package:flutter/material.dart';

void main() {
  runApp(RelationApp());
}

class RelationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Relation',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Relation'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Message'),
            Tab(text: 'Calling'),
            Tab(text: 'Files'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          MessageScreen(),
          CallingScreen(),
          FilesScreen(),
        ],
      ),
    );
  }
}

// ===== 1. MESSAGE =====
class MessageScreen extends StatefulWidget {
  @override
  _MessageScreenState createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  List<String> messages = [];
  TextEditingController _controller = TextEditingController();

  void sendMessage() {
    String text = _controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        messages.add(text);
      });
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: messages.isEmpty
              ? Center(child: Text('কোনো মেসেজ নেই, নিচে লিখে পাঠাও'))
              : ListView.builder(
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.all(8),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(messages[index]),
                    );
                  },
                ),
        ),
        Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: 'মেসেজ লেখো...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(width: 8),
              IconButton(
                icon: Icon(Icons.send, color: Colors.blue),
                onPressed: sendMessage,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ===== 2. CALLING =====
class CallingScreen extends StatefulWidget {
  @override
  _CallingScreenState createState() => _CallingScreenState();
}

class _CallingScreenState extends State<CallingScreen> {
  List<String> contacts = ['Rahim', 'Karim', 'Ajijur'];
  String? callingTo;
  bool inCall = false;

  void startCall(String name) {
    setState(() {
      callingTo = name;
      inCall = true;
    });
  }

  void endCall() {
    setState(() {
      inCall = false;
      callingTo = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (inCall) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person, size: 100, color: Colors.blue),
          SizedBox(height: 16),
          Text(callingTo!, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text('Calling...', style: TextStyle(fontSize: 16, color: Colors.grey)),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                backgroundColor: Colors.green,
                child: Icon(Icons.mic),
                onPressed: () {},
              ),
              SizedBox(width: 20),
              FloatingActionButton(
                backgroundColor: Colors.red,
                child: Icon(Icons.call_end),
                onPressed: endCall,
              ),
            ],
          ),
        ],
      );
    }

    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(child: Text(contacts[index][0])),
          title: Text(contacts[index]),
          trailing: IconButton(
            icon: Icon(Icons.call, color: Colors.green),
            onPressed: () => startCall(contacts[index]),
          ),
        );
      },
    );
  }
}

// ===== 3. FILES =====
class FilesScreen extends StatefulWidget {
  @override
  _FilesScreenState createState() => _FilesScreenState();
}

class _FilesScreenState extends State<FilesScreen> {
  List<String> files = [];
  TextEditingController _controller = TextEditingController();

  void addFile() {
    String text = _controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        files.add(text);
      });
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: files.isEmpty
              ? Center(child: Text('কোনো ফাইল নেই, নিচে ফাইলের নাম লিখে Add করো'))
              : ListView.builder(
                  itemCount: files.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Icon(Icons.insert_drive_file, color: Colors.orange),
                      title: Text(files[index]),
                      trailing: Icon(Icons.download),
                    );
                  },
                ),
        ),
        Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: 'ফাইলের নাম লেখো... যেমন photo.jpg',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(width: 8),
              ElevatedButton(
                onPressed: addFile,
                child: Text('Add'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}