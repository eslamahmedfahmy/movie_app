import 'package:flutter/widgets.dart';
import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/movies/domain/entities/movie.dart';
import 'package:movie_app/movies/domain/useCase/get_search_usecase.dart';
import 'package:movie_app/movies/presentation/controller/search_cubit/search_states.dart';

class SearchCubit extends Cubit<SearchStates>{
  SearchCubit(this.getSearchUseCase ) : super(InitialSearchState());
  static SearchCubit get(BuildContext context)=>BlocProvider.of(context);

  final GetSearchUseCase getSearchUseCase;
  bool searchIsLoading=false;
  List<Movie>searchList=[];
  void getSearchMovie(SearchParameters searchParameters)async{
    emit(SearchLoadingState());
    try{
      final result=await getSearchUseCase(searchParameters);
      searchIsLoading=true;
      result.fold((l) => emit(SearchErrorState()), (r){
        emit(SearchSuccessState());
        searchIsLoading=true;
        searchList=r;
      });
      emit(SearchSuccessState());
    }catch (e){
      emit(SearchErrorState());
      searchIsLoading=false;
      return log("Error in search="+e.toString());
    }
  }
}