import 'package:flutter/material.dart';

class TransaksiPage extends StatelessWidget {
  const TransaksiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final transaksi = [
      {
        'nama': 'didit teknik',
        'layanan': 'Servis Televisi',
        'status': 'Menunggu Konfirmasi',
        'tanggal': '26/03/2023 06:25'
      },
      {
        'nama': 'Danish Jaya Teknik',
        'layanan': 'Servis Mesin Cuci',
        'status': 'Menunggu Konfirmasi',
        'tanggal': '26/03/2023 06:25'
      },
      {
        'nama': 'Free Kusta',
        'layanan': 'Panggilan Servis',
        'status': 'Menunggu Konfirmasi',
        'tanggal': '26/03/2023 06:25'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaksi'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari kebutuhan servicemu...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: transaksi.length,
                itemBuilder: (context, index) {
                  final item = transaksi[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Colors.grey,
                        child: Icon(Icons.build, color: Colors.white),
                      ),
                      title: Text(item['nama']!),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item['layanan']!),
                          Text(item['tanggal']!,
                              style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                      trailing: Text(item['status']!,
                          style: const TextStyle(
                              color: Colors.orange, fontSize: 12)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
