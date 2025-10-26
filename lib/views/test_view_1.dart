import 'package:flutter/material.dart';

import 'package:provider/provider.dart';


class test_view_1 extends StatefulWidget {
  const test_view_1({super.key, required this.title});

  final String title;

  @override
  State<test_view_1> createState() => test_view_1_state();
}

class test_view_1_state extends State<test_view_1> {

  final TextEditingController _inputItemController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Consumer<test_provider_1>(

      builder: (context, provider_state, child) => Scaffold(

        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),

        body: Center(

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[

              TextField(
                controller: _inputItemController,
                decoration: InputDecoration(
                  labelText: "input data: ",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {

                  String inputItem = _inputItemController.text;

                  final stateoneProvider = context.read<test_provider_1>();

                  stateoneProvider.updateItem(inputItem);

                },
                child: const Text('updated data'),
              ),

              SizedBox(height: 20),

              const Text('data from provider/model 1: '),

              Text(
                provider_state.item,
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              SizedBox(height: 20),

              Text(
                provider_state.item2.toString(),
                style: Theme.of(context).textTheme.headlineMedium,
              ),

            ],
          ),

        ),

      ),

    );
  }
}
