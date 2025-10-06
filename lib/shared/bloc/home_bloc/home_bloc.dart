import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_portfolio/shared/bloc/home_bloc/home_event.dart';
import 'package:flutter_portfolio/shared/bloc/home_bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeState(true)) {
    on<FunctionChangeBool>(
      (event, emit) => emit(HomeState( !state.isLoading)),
    );
   
  }
}
