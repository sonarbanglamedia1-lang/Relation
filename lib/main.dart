import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyAsLWhumxggOPOpelGot4SruJnSg-vo51k',
      appId: '1:442532420040:android:e67e21d550368e92bfc8fd',
      messagingSenderId: '442532420040',
      projectId: 'relation-31e3b',
      storageBucket: 'relation-31e3b.firebasestorage.app',
    ),
  );
  runApp(const RelationApp());
}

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
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          return snap.hasData ? const HomeScreen() : const LoginScreen();
        },
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  bool isLogin = true;
  bool busy = false;
  String error = '';

  Future<void> submit() async {
    setState(() { busy = true; error = ''; });
    try {
      if (isLogin) {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailC.text.trim(), password: passC.text.trim());
      } else {
        final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailC.text.trim(), password: passC.text.trim());
        await FirebaseFirestore.instance.collection('users').doc(cred.user!.uid).set({
          'name': nameC.text.trim(),
          'email': emailC.text.trim(),
          'uid': cred.user!.uid,
        });
      }
    } on FirebaseAuthException catch (e) {
      setState(() => error = e.message ?? 'Something went wrong');
    } catch (e) {
      setState(() => error = '$e');
    }
    if (mounted) setState(() => busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.chat_bubble, size: 70, color: Color(0xFF25D366)),
              const SizedBox(height: 12),
              const Text('Relation', textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF008069))),
              const SizedBox(height: 30),
              if (!isLogin) ...[
                TextField(controller: nameC, decoration: const InputDecoration(
                  labelText: 'Your name', border: OutlineInputBorder())),
                const SizedBox(height: 14),
              ],
              TextField(controller: emailC, keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
              const SizedBox(height: 14),
              TextField(controller: passC, obscureText: true,
                decoration: const InputDecoration(labelText: 'Password (6+ letters)', border: OutlineInputBorder())),
              if (error.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(error, style: const TextStyle(color: Colors.red)),
              ],
              const SizedBox(height: 20),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFF008069),
                  padding: const EdgeInsets.symmetric(vertical: 16)),
                onPressed: busy ? null : submit,
                child: Text(busy ? 'Please wait...' : (isLogin ? 'Login' : 'Create account')),
              ),
              TextButton(
                onPressed: () => setState(() => isLogin = !isLogin),
                child: Text(isLogin ? 'New here? Create account' : 'Already have account? Login'),
              ),
            ],
          ),
        ),
      ),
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
  final me = FirebaseAuth.instance.currentUser!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF008069),
        foregroundColor: Colors.white,
        title: const Text('Relation', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'logout') FirebaseAuth.instance.signOut();
            },
            itemBuilder: (_) => const [PopupMenuItem(value: 'logout', child: Text('Logout'))],
          ),
        ],
      ),
      body: tab == 0 ? chatList() : Center(child: Text(
        tab == 1 ? 'Updates coming soon' : tab == 2 ? 'Communities coming soon' : 'Calls coming soon')),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.update_outlined), label: 'Updates'),
          NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'Communities'),
          NavigationDestination(icon: Icon(Icons.call_outlined), label: 'Calls'),
        ],
      ),
    );
  }

  Widget chatList() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final users = snap.data!.docs.where((d) => d.id != me.uid).toList();
        if (users.isEmpty) {
          return const Center(child: Padding(
            padding: EdgeInsets.all(24),
            child: Text('No one else yet.\nAsk a friend to install Relation and create an account, their name will show here.',
              textAlign: TextAlign.center),
          ));
        }
        return ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, i) {
            final u = users[i].data() as Map<String, dynamic>;
            final name = (u['name'] ?? 'User').toString();
            return ListTile(
              leading: CircleAvatar(radius: 26, backgroundColor: const Color(0xFFDFE5E7),
                child: Text(name.isEmpty ? '?' : name[0].toUpperCase(),
                  style: const TextStyle(fontSize: 20, color: Color(0xFF54656F)))),
              title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 17)),
              subtitle: Text((u['email'] ?? '').toString()),
              onTap: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => ChatScreen(otherUid: users[i].id, otherName: name))),
            );
          },
        );
      },
    );
  }
}

class ChatScreen extends StatefulWidget {
  final String otherUid;
  final String otherName;
  const ChatScreen({super.key, required this.otherUid, required this.otherName});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final me = FirebaseAuth.instance.currentUser!;

  String get chatId {
    final ids = [me.uid, widget.otherUid]..sort();
    return ids.join('_');
  }

  Future<void> send() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    controller.clear();
    await FirebaseFirestore.instance
        .collection('chats').doc(chatId).collection('messages').add({
      'text': text,
      'sender': me.uid,
      'time': FieldValue.serverTimestamp(),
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
            child: Text(widget.otherName[0].toUpperCase(),
              style: const TextStyle(color: Color(0xFF54656F)))),
          const SizedBox(width: 10),
          Text(widget.otherName, style: const TextStyle(fontSize: 17)),
        ]),
        actions: const [
          Icon(Icons.videocam), SizedBox(width: 18),
          Icon(Icons.call), SizedBox(width: 8),
        ],
      ),
      body: Column(children: [
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('chats').doc(chatId).collection('messages')
                .orderBy('time').snapshots(),
            builder: (context, snap) {
              if (!snap.hasData) return const Center(child: CircularProgressIndicator());
              final docs = snap.data!.docs;
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: docs.length,
                itemBuilder: (context, i) {
                  final m = docs[i].data() as Map<String, dynamic>;
                  final mine = m['sender'] == me.uid;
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
                      child: Text((m['text'] ?? '').toString()),
                    ),
                  );
                },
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
                onSubmitted: (_) => send(),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 26,
              backgroundColor: const Color(0xFF008069),
              child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: send),
            ),
          ]),
        ),
      ]),
    );
  }
}
