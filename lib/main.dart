import 'dart:async';
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/intro_one.dart';
import 'screens/intro_two.dart';
import 'screens/intro_three.dart';
import 'screens/sign_in.dart';
import 'screens/sign_up.dart';
import 'screens/verification.dart';
import 'screens/reset_password.dart';
import 'screens/home.dart';
import 'screens/search.dart';
import 'screens/event_list.dart';
import 'screens/event_details.dart';
import 'screens/notifications.dart';
import 'screens/profile.dart';
import 'screens/booking.dart';
import 'screens/payment.dart';
import 'screens/my_tickets.dart';
import 'ui.dart';
void main() => runApp(const EventHubApp());
class EventHubApp extends StatelessWidget {
 const EventHubApp({super.key});
 @override Widget build(BuildContext context) => MaterialApp(
 title:'EventHub', debugShowCheckedModeBanner:false,
 builder:(context,child)=>LayoutBuilder(builder:(context,limits){
   if(limits.maxWidth<=480)return child!;
   final width=limits.maxWidth<390?limits.maxWidth:390.0;
   final height=limits.maxHeight<844?limits.maxHeight:844.0;
   return ColoredBox(color:const Color(0xFFF1F2F7),child:Center(
     child:SizedBox(width:width,height:height,child:ClipRect(
       child:MediaQuery(data:MediaQuery.of(context).copyWith(size:Size(width,height)),child:child!),
     )),
   ));
 }),
 theme:ThemeData(useMaterial3:true,scaffoldBackgroundColor:Colors.white,colorScheme:ColorScheme.fromSeed(seedColor:blue),fontFamily:'Roboto',textTheme: const TextTheme(bodyMedium:TextStyle(color:ink)),appBarTheme:const AppBarTheme(backgroundColor:Colors.white,surfaceTintColor:Colors.transparent,foregroundColor:ink)),
 routes:{'/':(_)=>StartScreen(),
'/intro1':(_)=>const IntroOne(),
'/intro2':(_)=>const IntroTwo(),
'/intro3':(_)=>const IntroThree(),
'/login':(_)=>const SignIn(),
'/signup':(_)=>const SignUp(),
'/verify':(_)=>const Verification(),
'/reset':(_)=>const ResetPassword(),
'/home':(_)=>const Home(),
'/search':(_)=>const SearchScreen(),
'/events':(_)=>const EventList(),
'/details':(_)=>const EventDetails(),
'/booking':(_)=>const BookingScreen(),
'/payment':(_)=>const PaymentScreen(),
'/tickets':(_)=>const MyTicketsScreen(),
'/notifications':(_)=>const Notifications(),
'/profile':(_)=>const Profile()},
 );
}
class StartScreen extends StatefulWidget {
 const StartScreen({super.key});
 @override State<StartScreen> createState()=>_StartState();
}
class _StartState extends State<StartScreen>{
 Timer? timer;
 @override void initState(){super.initState();timer=Timer(const Duration(seconds:2),(){if(mounted)Navigator.pushReplacementNamed(context,'/intro1');});}
 @override void dispose(){timer?.cancel();super.dispose();}
 @override Widget build(BuildContext context)=>const SplashScreen();
}
