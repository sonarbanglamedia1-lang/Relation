import 'package:flutter/material.dart';

void main() => runApp(const RelationApp());

class RelationApp extends StatelessWidget {
  const RelationApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Relation',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF008069)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;

  final chats = [
    ['Rahim', 'Assalamu alaikum, kemon acho?', '10:30 AM', '2'],
    ['Karim', 'File ta pathiyechi', '9:15 AM', ''],
    ['Family Group', 'Maa: khawa hoyeche?', 'Yesterday', '5'],
    ['Sakib', 'Call dio free hole', 'Yesterday', ''],
    ['Nusrat', 'Thik ache', 'Monday', '1'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF008069),
        foregroundColor: Colors.white,
        title: const Text('Relation', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.camera_alt_outlined),
          SizedBox(width: 18),
          Icon(Icons.search),
          SizedBox(width: 18),
          Icon(Icons.more_vert),
          SizedBox(width: 8),
        ],
      ),
      body: tab == 0 ? chatList() : tab == 3 ? callList() : Center(child: Text(tab == 1 ? 'Updates' : 'Communities')),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF25D366),
        foregroundColor: Colors.white,
        onPressed: () {},
        child: Icon(tab == 3 ? Icons.add_call : Icons.chat),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.update_outlined), label: 'Updates'),
          NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'Communities'),
          NavigationDestination(icon: Icon(Icons.call_outlined), selectedIcon: Icon(Icons.call), label: 'Calls'),
        ],
      ),
    );
  }

  Widget chatList() {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, i) {
        final c = chats[i];
        return ListTile(
          leading: CircleAvatar(
            radius: 26,
            backgroundColor: const Color(0xFFDFE5E7),
            child: Text(c[0][0], style: const TextStyle(fontSize: 20, color: Color(0xFF54656F))),
          ),
          title: Text(c[0], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 17)),
          subtitle: Text(c[1], maxLines: 1, overflow: TextOverflow.ellipsis),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(c[2], style: TextStyle(fontSize: 12, color: c[3].isEmpty ? Colors.grey : const Color(0xFF25D366))),
              const SizedBox(height: 5),
              if (c[3].isNotEmpty)
                CircleAvatar(radius: 10, backgroundColor: const Color(0xFF25D366),
                  child: Text(c[3], style: const TextStyle(fontSize: 11, color: Colors.white))),
            ],
          ),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(name: c[0]))),
        );
      },
    );
  }

  Widget callList() {
    return ListView(
      children: chats.map((c) => ListTile(
        leading: CircleAvatar(radius: 26, backgroundColor: const Color(0xFFDFE5E7),
          child: Text(c[0][0], style: const TextStyle(color: Color(0xFF54656F)))),
        title: Text(c[0]),
        subtitle: const Text('Today, 9:00 AM'),
        trailing: const Icon(Icons.call, color: Color(0xFF008069)),
      )).toList(),
    );
  }
}

class ChatScreen extends StatefulWidget {
  final String name;
  const ChatScreen({super.key, required this.name});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final messages = <List<dynamic>>[
    ['Assalamu alaikum', false],
    ['Wa alaikumus salam, kemon acho?', true],
    ['Alhamdulillah valo achi', false],
  ];

  void send() {
    if (controller.text.trim().isEmpty) return;
    setState(() {
      messages.add([controller.text.trim(), true]);
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECE5DD),
      appBar: AppBar(
        backgroundColor: const Color(0xFF008069),
        foregroundColor: Colors.white,
        titleSpacing: 0,
        title: Row(children: [
          CircleAvatar(backgroundColor: const Color(0xFFDFE5E7),
            child: Text(widget.name[0], style: const TextStyle(color: Color(0xFF54656F)))),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(widget.name, style: const TextStyle(fontSize: 17)),
            const Text('online', style: TextStyle(fontSize: 12)),
          ]),
        ]),
        actions: const [
          Icon(Icons.videocam), SizedBox(width: 18),
          Icon(Icons.call), SizedBox(width: 18),
          Icon(Icons.more_vert), SizedBox(width: 8),
        ],
      ),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: messages.length,
            itemBuilder: (context, i) {
              final mine = messages[i][1] as bool;
              return Align(
                alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                  decoration: BoxDecoration(
                    color: mine ? const Color(0xFFD9FDD3) : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(messages[i][0]),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: 'Message',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.emoji_emotions_outlined),
                  suffixIcon: const Icon(Icons.attach_file),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none),
                ),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 26,
              backgroundColor: const Color(0xFF008069),
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.white),
                onPressed: send,
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
