import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'constants.dart';
import 'screens/home_screen.dart';
void main() {
 runApp(const MyApp());
}
class MyApp extends StatelessWidget {
 const MyApp({super.key});
 @override
 Widget build(BuildContext context) {
   return ScreenUtilInit(
     designSize: const Size(375, 812),
     minTextAdapt: true,
     splitScreenMode: true,
     builder: (context, child) {
       return MaterialApp(
         title: APP_NAME,
         debugShowCheckedModeBanner: false,
         theme: ThemeData(
           useMaterial3: true,
           colorScheme: ColorScheme.fromSeed(
             seedColor: FB_PRIMARY,
           ),
           scaffoldBackgroundColor:
               const Color(0xFFF0F2F5),
           appBarTheme: const AppBarTheme(
             backgroundColor: Colors.white,
             foregroundColor: FB_PRIMARY,
             surfaceTintColor: Colors.transparent,
             elevation: 0,
           ),
           bottomNavigationBarTheme:
               const BottomNavigationBarThemeData(
             backgroundColor: Colors.white,
             selectedItemColor: FB_PRIMARY,
             unselectedItemColor: Colors.grey,
           ),
         ),
         home: const HomeScreen(),
       );
     },
   );
 }
}