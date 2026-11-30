import 'package:flutter/material.dart';
import 'ui.dart';
class EventItem {
 final String name,art,date,location;
 const EventItem(this.name,this.art,this.date,this.location);
}
const concert=EventItem('International Band Music Concert','flowers','14 December, 2021','Gala Convention Center');
const events=[
 EventItem('Jo Malone London’s Mother’s Day Presents','flowers','Wed, Apr 28 • 5:30 PM','Radius Gallery · Santa Cruz, CA'),
 EventItem('A Virtual Evening of Smooth Jazz','jazz','Sat, May 1 • 2:00 PM','Lot 13 · Oakland, CA'),
 EventItem("Women's Leadership Conference 2021",'women','Sat, Apr 24 • 1:30 PM','53 Bush St · San Francisco, CA'),
 EventItem('International Kids Safe Parents Night Out','kids','Fri, Apr 23 • 6:00 PM','Lot 13 · Oakland, CA'),
 EventItem('Collectivity Plays the Music of Jimi','shoes','Mon, Jun 21 • 10:00 PM','Longboard Margarita Bar'),
 EventItem('International Gala Music Festival','gala','Sun, Apr 25 • 10:15 AM','36 Guild Street London, UK'),
];
final savedEvents=<EventItem>{};
final bookedEvents=<EventItem>{};
void openEvent(BuildContext c,EventItem e)=>Navigator.pushNamed(c,'/details',arguments:e);
class EventRow extends StatelessWidget{
 final EventItem event;final bool search;
 const EventRow(this.event,{super.key,this.search=false});
 @override Widget build(BuildContext c)=>Padding(padding:const EdgeInsets.only(bottom:12),child:Material(color:Colors.white,elevation:1,shadowColor:const Color(0x11000000),borderRadius:BorderRadius.circular(18),child:InkWell(borderRadius:BorderRadius.circular(18),onTap:()=>openEvent(c,event),child:Padding(padding:const EdgeInsets.all(8),child:Row(children:[ClipRRect(borderRadius:BorderRadius.circular(10),child:LocalArt(event.art,width:79,height:92)),const SizedBox(width:17),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(search?'1ST MAY- SAT -2:00 PM':event.date,style:const TextStyle(color:blue,fontSize:12)),const SizedBox(height:5),Text(event.name,maxLines:3,overflow:TextOverflow.ellipsis,style:TextStyle(fontWeight:FontWeight.w600,fontSize:search?18:15,color:ink)),if(!search)...[const SizedBox(height:6),Row(children:[const Icon(Icons.location_on,color:muted,size:15),Expanded(child:Text(event.location,style:const TextStyle(color:muted,fontSize:12),maxLines:1,overflow:TextOverflow.ellipsis))])]]))])))));
}
class FilterButton extends StatelessWidget{
 final VoidCallback onTap;const FilterButton(this.onTap,{super.key});
 @override Widget build(BuildContext c)=>FilledButton.icon(onPressed:onTap,icon:const Icon(Icons.filter_list_rounded,size:16),label:const Text('Filters',style:TextStyle(fontSize:12)),style:FilledButton.styleFrom(backgroundColor:blue,foregroundColor:Colors.white,visualDensity:VisualDensity.compact,padding:const EdgeInsets.symmetric(horizontal:10)));
}
Future<String?> chooseFilter(BuildContext c)=>showModalBottomSheet<String>(context:c,builder:(ctx)=>SafeArea(child:Column(mainAxisSize:MainAxisSize.min,children:[const Padding(padding:EdgeInsets.all(16),child:Text('Filter',style:TextStyle(fontSize:22,fontWeight:FontWeight.w600))),for(final s in ['All','Music','Art','Sports','Food'])ListTile(title:Text(s),onTap:()=>Navigator.pop(ctx,s))])));

class BookingDraft {
  final EventItem event;
  final int quantity, unitPrice;
  const BookingDraft(this.event, this.quantity, this.unitPrice);
  int get total => quantity * unitPrice;
}

class TicketOrder {
  final String id;
  final BookingDraft booking;
  final String method;
  const TicketOrder(this.id, this.booking, this.method);
}

final ticketOrders = <TicketOrder>[];

TicketOrder confirmDemoBooking(BookingDraft draft, String method) {
  final order = TicketOrder('EH-${DateTime.now().microsecondsSinceEpoch}', draft, method);
  ticketOrders.add(order);
  bookedEvents.add(draft.event);
  return order;
}
