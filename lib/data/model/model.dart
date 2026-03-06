class News {
  String? status;
  int? totalResults;
  List<Articles>? articles;
  News({this.status, this.totalResults ,this.articles});
  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      status: json['status'],
      totalResults: json['totalResults'],
      // هنا بنحول الـ List اللي جاية من الـ JSON لـ Objects من نوع ArticleModel
      articles: json['articles'] != null
          ? (json['articles'] as List).map((i) => Articles.fromJson(i)).toList()
          : null,
    );
  }
}

class Articles {
  List articles = [];
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;
  Articles({
    this.author,
    this.content,
    this.description,
    this.publishedAt,
    this.title,
    this.url,
    this.urlToImage,
  });
  Articles.fromJson(Map<String, dynamic> json)
    : this(
        author: json['author'],
        title: json['title'],
        description: json['description'],
        url: json['url'],
        urlToImage: json['urlToImage'],
        content: json['content'],
        publishedAt: json['publishedAt'],
      );
  //https://newsapi.org/v2/everything?q=bitcoin&apiKey=16db703ebe8c44f19665ea4d408b064b
}
