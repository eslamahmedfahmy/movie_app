import 'package:flutter_test/flutter_test.dart';
import 'package:movie_app/movies/data/models/movie_details_model.dart';
import 'package:movie_app/movies/data/models/movie_model.dart';

void main() {
  test('MovieModel.fromJson reads the TMDB keys the app relies on', () {
    final movie = MovieModel.fromJson({
      'id': 7,
      'overview': 'A film about films.',
      'title': 'Example',
      'backdrop_path': '/poster.jpg',
      'genre_ids': [12, 28],
      'vote_average': 7.5,
      'release_date': '2026-01-02',
    });

    expect(movie.id, 7);
    expect(movie.title, 'Example');
    expect(movie.backdropPath, '/poster.jpg');
    expect(movie.genreIds, [12, 28]);
    expect(movie.voteAverage, 7.5);
    expect(movie.releaseDate, '2026-01-02');
  });

  test('MovieDetailsModel.fromJson maps the genre list', () {
    final details = MovieDetailsModel.fromJson({
      'backdrop_path': '/back.jpg',
      'id': 9,
      'overview': 'Details.',
      'release_date': '2025-12-31',
      'runtime': 128,
      'title': 'Details Example',
      'vote_average': 8.1,
      'genres': [
        {'id': 28, 'name': 'Action'},
        {'id': 12, 'name': 'Adventure'},
      ],
    });

    expect(details.id, 9);
    expect(details.runtime, 128);
    expect(details.genres.length, 2);
    expect(details.genres.first.name, 'Action');
  });

  test('two movies with the same values are equal', () {
    const a = MovieModel(id: 1, overview: 'o', title: 't', backdropPath: '/b', genreIds: [1], voteAverage: 5.0, releaseDate: '2026-01-01');
    const b = MovieModel(id: 1, overview: 'o', title: 't', backdropPath: '/b', genreIds: [1], voteAverage: 5.0, releaseDate: '2026-01-01');
    expect(a, b);
  });
}
