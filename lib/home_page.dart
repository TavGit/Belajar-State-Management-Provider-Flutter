import 'package:belajar_provider_otodidak/provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CounterProvider>(
      create: (context) => CounterProvider(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "Belajar State Management Provider",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Tekan Tombol untuk melakukan perubahan angka",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 60),
              Consumer<CounterProvider>(
                builder:
                    (context, value, child) => Text(
                      value.counter.toString(),
                      style: TextStyle(fontSize: 50),
                    ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Consumer<CounterProvider>(
                      builder: (context, value, child) {
                        return FloatingActionButton(
                          onPressed: () {
                            setState(() {
                              value.decrementCounter();
                            });
                          },
                          child: Icon(Icons.remove),
                        );
                      },
                    ),
                    Consumer<CounterProvider>(
                      builder: (context, value, child) {
                        return FloatingActionButton(
                          onPressed: () {
                            setState(() {
                              value.incrementCounter();
                              print("Counter ditambah ${value.counter}");
                            });
                          },
                          child: Icon(Icons.add),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
