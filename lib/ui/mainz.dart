import 'package:flutter/material.dart';
import '../data/znews.dart';
import '../utils/getz.dart';
import 'detailz.dart';
import 'package:intl/intl.dart';

class MainZ extends StatefulWidget {
  const MainZ({super.key});
  @override
  State<MainZ> createState() => _MainZState();
}
class _MainZState extends State<MainZ> {
  late Future<List<ZNews>> f;
  List<ZNews> lst = [];
  List<ZNews> tmp = [];
  String s = '';
  String cat = 'all';
  List<String> cats = ['all', 'sport', 'tech', 'health', 'gen'];
  @override
  void initState() {
    super.initState();
    f = GetZ.loadAll();
    f.then((v) {
      lst = v;
      tmp = lst;
      print('Init complete, loaded ${lst.length} news');
      setState(() {});
    });
  }
  void _filter() {
    tmp = lst.where((n) {
      final tMatch = n.t.toLowerCase().contains(s.toLowerCase());
      final dMatch = n.d.toLowerCase().contains(s.toLowerCase());
      final cMatch = cat == 'all' || n.cat == cat;
      return (tMatch || dMatch) && cMatch;
    }).toList();

    setState(() {});
    print('Filtered: ${tmp.length}');
  }
  Widget _buildImage(String url) {
    final defaultImage =
        'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg';
    return Image.network(
      url.isNotEmpty ? url : defaultImage,
      height: 180,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Image.network(
          defaultImage,
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Habar'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () => print('Bell clicked'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search news...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12))),
              ),
              onChanged: (v) {
                s = v;
                _filter();
              },
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: cats.length,
              itemBuilder: (ctx, i) {
                final x = cats[i];
                final sel = x == cat;
                return GestureDetector(
                  onTap: () {
                    cat = x;
                    _filter();
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: sel ? Colors.blue : Colors.grey[300],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        x,
                        style: TextStyle(
                            color: sel ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: tmp.isEmpty
                ? const Center(child: Text('No news found'))
                : ListView.builder(
              itemCount: tmp.length,
              itemBuilder: (ctx, i) {
                final n = tmp[i];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => DetailZ(n: n)));
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12)),
                          child: _buildImage(n.i),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(n.t,
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold)),
                        ),
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                              '${n.a} • ${DateFormat.yMMMd().format(n.dt)}',
                              style:
                              const TextStyle(color: Colors.grey)),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
