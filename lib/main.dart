import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/core/routes/routes.page.dart';
import 'app/core/routes/routes.path.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Bottom Nav 3 Pages',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      debugShowCheckedModeBanner: false,
      initialRoute: RoutesPath.main,
      getPages: RoutePages.pages,
    );
  }
}
