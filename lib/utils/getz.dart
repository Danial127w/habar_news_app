import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/znews.dart';
import '../secrets.dart';

class GetZ {
  static Future<List<ZNews>> loadAll() async {
    print('Start loading news...');
    final res = await http.get(Uri.parse(
        'https://newsapi.org/v2/top-headlines?country=us&apiKey=$NN'));
    final data = jsonDecode(res.body);
    List<ZNews> lst = [];
    for (var x in data['articles']) {
      var n = ZNews.fromJson(x);
      if (n.t.toLowerCase().contains('sport')) n.cat = 'sport';
      else if (n.t.toLowerCase().contains('tech')) n.cat = 'tech';
      else if (n.t.toLowerCase().contains('health')) n.cat = 'health';
      else n.cat = 'gen';
      lst.add(n);
    }
    print('Loaded ${lst.length} items');
    return lst;
  }
}
