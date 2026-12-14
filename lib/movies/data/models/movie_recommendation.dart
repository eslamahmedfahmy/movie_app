import 'package:movie_app/movies/domain/entities/recommendations.dart';

class MovieRecommendationModel extends Recommendations{
  const MovieRecommendationModel({required super.id, required super.backdropPath});

  factory MovieRecommendationModel.fromJson(Map<String,dynamic>json)=>MovieRecommendationModel(
    id: json["id"],
    backdropPath: json["backdrop_path"]??"/mN0iadY7U4mUvXuoLBwwjtGAD32.jpg",
  );
}