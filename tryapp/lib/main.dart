import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tryapp/provider/address_provider.dart';
import 'package:tryapp/screen/all_address.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
         ChangeNotifierProvider(create: (context) => AddressProvider(),)
      ], child:
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: AllAddress(),
      ) ,
    );
  }
}
