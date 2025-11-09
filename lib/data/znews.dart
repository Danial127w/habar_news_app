class ZNews {
  String t;
  String d;
  String i;
  String a;
  DateTime dt;
  String u;
  String cat;

  ZNews({
    required this.t,
    required this.d,
    required this.i,
    required this.a,
    required this.dt,
    required this.u,
    this.cat = 'gen',
  });
  factory ZNews.fromJson(Map<String, dynamic> json) {
    return ZNews(
      t: json['title'] ?? '',
      d: json['description'] ?? '',
      i: json['urlToImage'] ?? '',
      a: json['author'] ?? 'Unknown',
      dt: DateTime.tryParse(json['publishedAt'] ?? '') ?? DateTime.now(),
      u: json['url'] ?? '',
      cat: json['category'] ?? 'gen',
    );
  }
}
