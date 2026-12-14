import 'package:get_it/get_it.dart';
import 'package:movie_app/movies/data/dataSource/movie_remote_data_source.dart';
import 'package:movie_app/movies/data/repository/movies_repository.dart';
import 'package:movie_app/movies/domain/repository/base_movie_repo.dart';
import 'package:movie_app/movies/domain/useCase/get_keyword_use_case.dart';
import 'package:movie_app/movies/domain/useCase/get_movie_details_use_case.dart';
import 'package:movie_app/movies/domain/useCase/get_movie_recommendation_use_case.dart';
import 'package:movie_app/movies/domain/useCase/get_movie_video_usecase.dart';
import 'package:movie_app/movies/domain/useCase/get_now_playing_use_case.dart';
import 'package:movie_app/movies/domain/useCase/get_popular_movie_use_case.dart';
import 'package:movie_app/movies/domain/useCase/get_search_usecase.dart';
import 'package:movie_app/movies/domain/useCase/get_top_rated_movie_use_case.dart';
import 'package:movie_app/movies/domain/useCase/get_upcoming_usecase.dart';

final sl = GetIt.instance;

class ServiceLocator{
  void init(){
    //use CAse
    sl.registerLazySingleton(() => GetNowPlayingMoviesUseCAse(sl()));
    sl.registerLazySingleton(() => GetTopRatedMoviesUseCase(sl()));
    sl.registerLazySingleton(() => GetPopularMoviesUseCase(sl()));
    sl.registerLazySingleton(() => GetMovieDetailsUseCase(sl()));
    sl.registerLazySingleton(() => GetMovieRecommendationUseCase(sl()));
    sl.registerLazySingleton(() => GetUpcomingMovieUseCase(sl()));
    sl.registerLazySingleton(() => GetSearchUseCase(sl()));
    sl.registerLazySingleton(() => GetMovieVideoUseCase(sl()));
    sl.registerLazySingleton(() => GetKeywordsUseCase(sl()));



    //Repository
    sl.registerLazySingleton<BaseMovieRepository>(() => MoviesRepository(sl()));

    //Data source
    //registerLazySingleton دي معناها ان ال object اللي انا بكريته متستعملوش الا لما انا استدعيه
    sl.registerLazySingleton<BaseMovieRemoteDataSource>(() => MovieRemoteDataSource());


  }
}