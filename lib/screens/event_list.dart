import 'package:flutter/material.dart';import '../ui.dart';import '../events.dart';
class EventList extends StatefulWidget{const EventList({super.key});@override State<EventList> createState()=>_Events();}
class _Events extends State<EventList>{
 String mode='All';
 @override Widget build(BuildContext c){final items=mode=='Saved'?savedEvents.toList():mode=='Booked'?bookedEvents.toList():events;
 return Scaffold(appBar:AppBar(title:const Text('Events',style:TextStyle(fontWeight:FontWeight.w600)),actions:[IconButton(onPressed:()=>available(c,'/search'),icon:const Icon(Icons.search)),PopupMenuButton<String>(onSelected:(v){if(v=='Booked'){available(c,'/tickets');}else{setState(()=>mode=v);}},itemBuilder:(_)=>[for(final s in ['All','Saved','Booked'])PopupMenuItem(value:s,child:Text(s))])]),body:items.isEmpty?const Center(child:Text('No Upcoming Event')):ListView(padding:const EdgeInsets.fromLTRB(24,8,24,16),children:[for(final e in items)EventRow(e)]));}
}