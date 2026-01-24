import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Fake user data for now since Auth is mocked in UI but init in backend
    const userEmail = "movie.fan@cinelo.com";
    
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
          const SizedBox(height: 16),
          const Center(child: Text("John Doe", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
          const Center(child: Text(userEmail, style: TextStyle(color: Colors.grey))),
          const SizedBox(height: 30),
          ListTile(
            leading: const Icon(Icons.local_activity, color: Colors.red),
            title: const Text('My Tickets'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/tickets'),
          ),
          const ListTile(leading: Icon(Icons.favorite, color: Colors.red), title: Text('Watchlist'), trailing: Icon(Icons.chevron_right)),
          const ListTile(leading: Icon(Icons.emoji_events, color: Colors.amber), title: Text('Achievements'), subtitle: Text('Quiz Master Level 3'), trailing: Icon(Icons.chevron_right)),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Log Out'),
            onTap: () {
              // FirebaseAuth.instance.signOut(); // Use this when real auth is active
              context.go('/login');
            },
          ),
        ],
      ),
    );
  }
}