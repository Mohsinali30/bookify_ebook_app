// lib/models/MoviesModel.dart
class MoviesModel {
  MoviesModel({List<Movies>? movies}) {
    _movies = movies;
  }

  MoviesModel.fromJson(dynamic json) {
    if (json['movies'] != null) {
      _movies = [];
      for (var v in json['movies']) {
        _movies?.add(Movies.fromJson(v));
      }
    }
  }

  List<Movies>? _movies;
  List<Movies>? get movies => _movies;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_movies != null) {
      map['movies'] = _movies?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Movies {
  Movies({
    this.id,
    this.title,
    this.year,
    this.genres,
    this.ratings,
    this.poster,
    this.contentRating,
    this.duration,
    this.releaseDate,
    this.averageRating,
    this.originalTitle,
    this.storyline,
    this.actors,
    this.imdbRating,
    this.posterurl,
  });

  Movies.fromJson(dynamic json) {
    id = json['id']?.toString();
    title = json['title']?.toString();
    year = json['year']?.toString();
    genres = json['genres'] != null ? List<String>.from(json['genres']) : [];
    ratings = json['ratings'] != null ? List<int>.from(json['ratings']) : [];
    poster = json['poster']?.toString();
    contentRating = json['contentRating']?.toString();
    duration = json['duration']?.toString();
    releaseDate = json['releaseDate']?.toString();
    averageRating = _toNumSafe(json['averageRating']);
    originalTitle = json['originalTitle']?.toString();
    storyline = json['storyline']?.toString();
    actors = json['actors'] != null ? List<String>.from(json['actors']) : [];
    imdbRating = _toNumSafe(json['imdbRating']);
    posterurl = json['posterurl']?.toString();
  }

  String? id;
  String? title;
  String? year;
  List<String>? genres;
  List<int>? ratings;
  String? poster;
  String? contentRating;
  String? duration;
  String? releaseDate;
  num? averageRating;
  String? originalTitle;
  String? storyline;
  List<String>? actors;
  num? imdbRating;
  String? posterurl;

  static num? _toNumSafe(dynamic v) {
    if (v == null) return null;
    if (v is num) return v;
    return num.tryParse(v.toString());
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['year'] = year;
    map['genres'] = genres;
    map['ratings'] = ratings;
    map['poster'] = poster;
    map['contentRating'] = contentRating;
    map['duration'] = duration;
    map['releaseDate'] = releaseDate;
    map['averageRating'] = averageRating;
    map['originalTitle'] = originalTitle;
    map['storyline'] = storyline;
    map['actors'] = actors;
    map['imdbRating'] = imdbRating;
    map['posterurl'] = posterurl;
    return map;
  }
}
