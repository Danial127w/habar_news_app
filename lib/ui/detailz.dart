import 'package:flutter/material.dart';
import '../data/znews.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailZ extends StatelessWidget {
  final ZNews n;
  const DetailZ({super.key, required this.n});
  @override
  Widget build(BuildContext context) {
    final defaultImage =
        'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg';
    return Scaffold(
      appBar: AppBar(title: const Text('Habar')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              n.i.isNotEmpty ? n.i : defaultImage,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  defaultImage,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n.t,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('${n.a} • ${DateFormat.yMMMd().format(n.dt)}',
                      style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 12),
                  Text(n.d),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () async {
                      if (await canLaunch(n.u)) await launch(n.u);
                    },
                    child: const Text('Read Full Article'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
