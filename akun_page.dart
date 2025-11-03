import 'package:flutter/material.dart';

class AkunPage extends StatelessWidget {
  const AkunPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Akun Saya'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.grey,
              radius: 25,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: const Text('abidin'),
            subtitle: const Text('abidincomp@gmail.com\n6281234563054'),
            isThreeLine: true,
            trailing: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
              ),
              onPressed: () {},
              child: const Text('Edit', style: TextStyle(color: Colors.white)),
            ),
          ),
          const Divider(),
          buildMenu(Icons.lock_outline, 'Ubah Password'),
          buildMenu(Icons.article_outlined, 'Ketentuan Layanan'),
          buildMenu(Icons.privacy_tip_outlined, 'Kebijakan Privasi'),
          buildMenu(Icons.chat, 'Whatsapp Admin'),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Keluar', style: TextStyle(color: Colors.red)),
            onTap: () {},
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text('Version V 1.3.6',
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ),
        ],
      ),
    );
  }

  ListTile buildMenu(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.purple),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}
