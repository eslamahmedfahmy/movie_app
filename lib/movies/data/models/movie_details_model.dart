import 'package:movie_app/movies/domain/entities/movie_details.dart';

class MovieDetailsModel extends MovieDetial{
  const MovieDetailsModel({required super.backdropPath, required super.id, required super.overview, required super.releaseDate, required super.runtime, required super.title, required super.voteAverage, required super.genres});

  factory MovieDetailsModel.fromJson(Map<String,dynamic>json)=>MovieDetailsModel(
    backdropPath: json["backdrop_path"],
    id: json["id"],
    overview: json["overview"],
    releaseDate: json["release_date"],
    runtime: json["runtime"],
    title: json["title"],
    voteAverage: json["vote_average"],
    genres: List<GenersModel>.from(json["genres"].map((e)=>GenersModel.fromJson(e))),
  );
}

class GenersModel extends Genres{
  const GenersModel({required super.id, required super.name});

  factory GenersModel.fromJson(Map<String,dynamic>json)=>GenersModel(
    id: json["id"],
    name: json["name"],
  );
}