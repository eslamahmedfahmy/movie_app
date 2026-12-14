import 'package:movie_app/movies/domain/entities/search.dart';

class SearchModel extends Search{
  const SearchModel({required super.id, required super.overview, required super.title, required super.backdropPath});

  factory SearchModel.fromJson(Map<String,dynamic>json)=>SearchModel(
    id: json["id"]??"",
    overview: json["overview"]??"",
    title: json["title"]??"",
    backdropPath: json["backdrop_path"]??"",
  );
}