import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/services/service_locator.dart';
import 'package:movie_app/movies/domain/useCase/get_search_usecase.dart';
import 'package:movie_app/movies/presentation/controller/search_cubit/search_cubit.dart';
import 'package:movie_app/movies/presentation/controller/search_cubit/search_states.dart';

class SearchScreen extends StatelessWidget {
  final SearchParameters searchItem;
  const SearchScreen({super.key, required this.searchItem});

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (BuildContext context)=>SearchCubit(sl(),)..getSearchMovie(searchItem),
      child: BlocConsumer<SearchCubit,SearchStates>(
        listener: (context,state){},
        builder: (context,state){
          var cubit=SearchCubit.get(context);

          return Scaffold(
            appBar: AppBar(),
            body: IconButton(
              onPressed: (){
                cubit.getSearchMovie(searchItem);
              }, icon: Icon(Icons.search),

            ),
          );
        },
      ),
    );
  }
}