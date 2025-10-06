import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_portfolio/shared/bloc/home_bloc/home_bloc.dart';
import 'package:flutter_portfolio/shared/bloc/home_bloc/home_event.dart';
import 'package:flutter_portfolio/shared/bloc/home_bloc/home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeBloc = BlocProvider.of<HomeBloc>(context);
    return Scaffold(
      body: Center(
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) => state.isLoading
              ? CupertinoActivityIndicator()
              : Text("Is not loading"),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          homeBloc.add(FunctionChangeBool());
        },
        child: Icon(Icons.refresh),
      ),
    );
  }
}
