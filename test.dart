import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("مثال Button ها")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // ElevatedButton
              ElevatedButton(
                onPressed: () {
                  print("Elevated Button کلیک شد 🌸");
                },
                child: const Text("Elevated Button"),
              ),

              const SizedBox(height: 20), // فاصله بین دکمه‌ها

              // TextButton
              TextButton(
                onPressed: () {
                  print("Text Button کلیک شد 🌼");
                },
                child: const Text("Text Button"),
              ),

              const SizedBox(height: 20),

              // OutlinedButton
              OutlinedButton(
                onPressed: () {
                  print("Outlined Button کلیک شد 💜");
                },
                child: const Text("Outlined Button"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}




ListView.separated(
physics: BouncingScrollPhysics(),
itemCount: currency.length,
itemBuilder: (BuildContext context, int position) {
return Padding(
padding: const EdgeInsets.only(top: 8.0),
child: MyItems(position, currency),
);
},
separatorBuilder: (BuildContext context, int index) {
if ((index + 1) % 4 == 0) {
return Padding(
padding: const EdgeInsets.only(top: 8.0),
child: Add(),
);
} else {
return SizedBox.shrink();
}
},
),