import 'package:flutter/material.dart';

import 'package:team4_group_project/models/test_model.dart';

import 'package:provider/provider.dart';


class test_view extends StatefulWidget {

  const test_view({super.key, required this.title});

  final String title;

  @override
  State<test_view> createState() => my_test_view();

}

class my_test_view extends State<test_view> {

  @override
  Widget build(BuildContext context) {

    return Consumer<test_model>(
      builder: (context, model_value, child) => Scaffold(
        appBar: AppBar(

          backgroundColor: Theme.of(context).colorScheme.inversePrimary,

          title: Text(widget.title),

        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: <Widget>[
              TextField(
                //controller: _controller,

                decoration: InputDecoration(
                  labelText: 'Counter Value: ${model_value.counter}',

                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }
}