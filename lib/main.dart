import 'package:flutter/material.dart';
void main() { runApp(RelationApp()); }
class RelationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Relation',
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: Text('Relation'),
            bottom: TabBar(tabs: [Tab(text: 'Message'), Tab(text: 'Calling'), Tab(text: 'Files')]),
          ),
          body: TabBarView(children: [
            Center(child: Text('Message - Coming Soon')),
            Center(child: Text('Calling - Coming Soon')),
            Center(child: Text('File Transfer - Coming Soon')),
          ]),
        ),
      ),
    );
  }
}
