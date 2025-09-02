import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/counter_app_bloc.dart';
import '../bloc/counter_app_event.dart';
import '../bloc/counter_app_state.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App'),
      ),
      body: BlocConsumer<CounterAppBloc, CounterAppState>(
        listener: (context, state) {
          if (state is CounteAppUpdate && state.showMessage == true) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is CounteAppUpdate) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      state.counter.toString(),
                      style: const TextStyle(fontSize: 30),
                    ),
                    const SizedBox(
                      height: 60,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                            onPressed: () {
                              context.read<CounterAppBloc>().add(Increment());
                            },
                            child:const Icon(Icons.add)),
                        ElevatedButton(
                            onPressed: () {
                              context.read<CounterAppBloc>().add(Decrement());
                            },
                            child:const Icon(Icons.remove)),
                      ],
                    )
                  ],
                ),
              ),
            );
          }
          return Center(
            child: Text('App Error'),
          );
        },
      ),
    );
  }
}
