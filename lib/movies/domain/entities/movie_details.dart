import 'package:equatable/equatable.dart';

class MovieDetial extends Equatable{

  final String backdropPath;
  final int id;
  final String overview;
  final String releaseDate;
  final int runtime;
  final String title;
  final double voteAverage;
  final List<Genres>genres;

  const MovieDetial(
      {
        required this.backdropPath,
        required this.id,
        required this.overview,
        required this.releaseDate,
        required this.runtime,
        required this.title,
        required this.voteAverage,
        required this.genres,
      });

  @override
  // TODO: implement props
  List<Object?> get props => [
    backdropPath,
    id,overview,releaseDate,runtime,
    title,voteAverage,genres,
  ];

}

class Genres extends Equatable{
  final int id;
  final String name;

  const Genres({required this.id,required this.name});

  @override
  // TODO: implement props
  List<Object?> get props =>[id,name];

}