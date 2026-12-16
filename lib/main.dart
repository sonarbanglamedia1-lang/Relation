import 'package:flutter/material.dart';
void main() { runApp(RelationApp()); }
class RelationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Relation', home: HomePage());
  }
}
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  int _index = 0;
  List<String> messages = ['Hi! Relation এ স্বাগতম'];
  TextEditingController _ctrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Relation')),
      body: _index == 0 ? _messageTab() : _index == 1 ? _callTab() : _fileTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Message'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Calling'),
          BottomNavigationBarItem(icon: Icon(Icons.folder), label: 'Files'),
        ],
      ),
    );
  }
  Widget _messageTab() {
    return Column(children: [
      Expanded(child: ListView.builder(itemCount: messages.length, itemBuilder: (c, i) => ListTile(title: Text(messages[i])))),
      Row(children: [
        Expanded(child: TextField(controller: _ctrl, decoration: InputDecoration(hintText: 'Message লেখো...'))),
        IconButton(icon: Icon(Icons.send), onPressed: () { if (_ctrl.text.isNotEmpty) { setState(() { messages.add(_ctrl.text); _ctrl.clear(); }); } }),
      ]),
    ]);
  }
  Widget _callTab() {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(Icons.account_circle, size: 100),
      Text('Ajijur', style: TextStyle(fontSize: 24)),
      SizedBox(height: 20),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        FloatingActionButton(onPressed: () {}, child: Icon(Icons.call), backgroundColor: Colors.green),
        SizedBox(width: 20),
        FloatingActionButton(onPressed: () {}, child: Icon(Icons.videocam), backgroundColor: Colors.blue),
      ]),
      SizedBox(height: 10),
      Text('Voice / Video Call - Coming Soon'),
    ]));
  }
  Widget _fileTab() {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(Icons.folder_open, size: 80),
      Text('File Transfer'),
      SizedBox(height: 20),
      ElevatedButton.icon(onPressed: () {}, icon: Icon(Icons.attach_file), label: Text('File Select করো')),
      SizedBox(height: 10),
      Text('ছবি, ভিডিও, ডকুমেন্ট পাঠানো যাবে'),
    ]));
  }
}