import 'package:flutter/material.dart';
const blue=Color(0xFF5669FF), ink=Color(0xFF120D26), muted=Color(0xFF747688);
void go(BuildContext c,String route)=>Navigator.pushNamed(c,route);
void replace(BuildContext c,String route)=>Navigator.pushReplacementNamed(c,route);
void notice(BuildContext c,String text)=>ScaffoldMessenger.of(c).showSnackBar(SnackBar(content:Text(text)));
void available(BuildContext c,String route){
 if(ModalRoute.of(c)?.settings.name==route)return;
 // Intermediate branches may not include later routes.
 try{go(c,route);}catch(_){notice(c,'Coming soon');}
}
class LocalArt extends StatelessWidget{
 final String name;final double? width,height;final BoxFit fit;final IconData fallback;
 const LocalArt(this.name,{super.key,this.width,this.height,this.fit=BoxFit.cover,this.fallback=Icons.image_outlined});
 @override Widget build(BuildContext c)=>Image.asset('assets/images/$name.png',width:width,height:height,fit:fit,errorBuilder:(_,__,___)=>Container(width:width,height:height,color:const Color(0xFFF0F1FF),alignment:Alignment.center,child:Icon(fallback,color:blue,size:32)));
}
class ActionButton extends StatelessWidget{
 final String label;final VoidCallback onTap;const ActionButton(this.label,this.onTap,{super.key});
 @override Widget build(BuildContext c)=>Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:272),child:SizedBox(height:58,width:double.infinity,child:FilledButton(onPressed:onTap,style:FilledButton.styleFrom(backgroundColor:blue,foregroundColor:Colors.white,elevation:3,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(15))),child:Stack(alignment:Alignment.center,children:[Padding(padding:const EdgeInsets.symmetric(horizontal:32),child:FittedBox(fit:BoxFit.scaleDown,child:Text(label,style:const TextStyle(fontSize:16,letterSpacing:1,fontWeight:FontWeight.w600)))),Align(alignment:Alignment.centerRight,child:CircleAvatar(radius:15,backgroundColor:const Color(0xFF4355DA),child:const Icon(Icons.arrow_forward,size:19,color:Colors.white)))])))));
}
class AuthField extends StatefulWidget{
 final String hint;final IconData icon;final TextEditingController controller;final bool secret;final TextInputType? keyboard;final bool autofocus;
 const AuthField(this.hint,this.icon,this.controller,{super.key,this.secret=false,this.keyboard,this.autofocus=false});
 @override State<AuthField> createState()=>_AuthFieldState();
}
class _AuthFieldState extends State<AuthField>{
 bool hide=true;
 @override Widget build(BuildContext c)=>Padding(padding:const EdgeInsets.only(bottom:19),child:TextFormField(controller:widget.controller,autofocus:widget.autofocus,keyboardType:widget.keyboard,obscureText:widget.secret&&hide,validator:(v){if(v==null||v.trim().isEmpty)return 'Required';if(widget.keyboard==TextInputType.emailAddress&&!v.contains('@'))return 'Invalid email';return null;},decoration:InputDecoration(hintText:widget.hint,hintStyle:const TextStyle(color:muted,fontSize:14),prefixIcon:Icon(widget.icon,color:muted,size:21),suffixIcon:widget.secret?IconButton(onPressed:()=>setState(()=>hide=!hide),icon:Icon(hide?Icons.visibility_off_outlined:Icons.visibility_outlined,color:muted,size:20)):null,contentPadding:const EdgeInsets.symmetric(vertical:17),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(12),borderSide:const BorderSide(color:Color(0xFFE0E0E0))),border:OutlineInputBorder(borderRadius:BorderRadius.circular(12)))));
}
class AuthShell extends StatelessWidget{
 final Widget child;final bool back;const AuthShell({super.key,required this.child,this.back=true});
 @override Widget build(BuildContext c)=>Scaffold(body:Container(width:double.infinity,height:double.infinity,decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topRight,end:Alignment.bottomLeft,colors:[Color(0xFFF8F3F5),Colors.white,Colors.white,Color(0xFFF4F2FD)],stops:[0,.27,.72,1])),child:SafeArea(child:SingleChildScrollView(padding:const EdgeInsets.symmetric(horizontal:28,vertical:8),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[if(back)IconButton(onPressed:()=>Navigator.maybePop(c),icon:const Icon(Icons.arrow_back),padding:EdgeInsets.zero,alignment:Alignment.centerLeft),child])))));
}
class SocialButtons extends StatelessWidget{
 const SocialButtons({super.key});
 @override Widget build(BuildContext c)=>Center(child:Column(children:[const SizedBox(height:30),const Text('OR',style:TextStyle(color:muted,fontWeight:FontWeight.w600)),const SizedBox(height:13),for(final x in [('Google','google'),('Facebook','facebook')])Padding(padding:const EdgeInsets.only(bottom:16),child:SizedBox(height:56,width:272,child:ElevatedButton(onPressed:()=>notice(c,'Social login is not connected in this demo.'),style:ElevatedButton.styleFrom(backgroundColor:Colors.white,foregroundColor:ink,elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(12))),child:Row(mainAxisAlignment:MainAxisAlignment.center,children:[LocalArt(x.$2,width:30,height:30,fit:BoxFit.contain),const SizedBox(width:16),Text('Login with ${x.$1}',style:const TextStyle(fontSize:16))]))))]));
}
class IntroLayout extends StatelessWidget{
 final int index; final String title,art;const IntroLayout({super.key,required this.index,required this.title,required this.art});
 @override Widget build(BuildContext c)=>Scaffold(body:SafeArea(bottom:false,child:Column(children:[Expanded(child:Padding(padding:const EdgeInsets.only(top:35),child:LocalArt(art,width:double.infinity,fit:BoxFit.contain,fallback:Icons.phone_android))),Container(width:double.infinity,padding:const EdgeInsets.fromLTRB(32,41,32,36),decoration:const BoxDecoration(color:blue,borderRadius:BorderRadius.vertical(top:Radius.circular(48))),child:Column(children:[Text(title,textAlign:TextAlign.center,style:const TextStyle(color:Colors.white,fontSize:23,height:1.45,fontWeight:FontWeight.w600)),const SizedBox(height:16),const Text('In publishing and graphic design, Lorem is a placeholder text commonly',textAlign:TextAlign.center,style:TextStyle(color:Color(0xFFCCD1FF),fontSize:15,height:1.7)),const SizedBox(height:38),Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[TextButton(onPressed:()=>available(c,'/login'),child:const Text('Skip',style:TextStyle(color:Color(0xFFB8BFFF),fontSize:18))),Row(children:List.generate(3,(i)=>Container(margin:const EdgeInsets.all(4),width:8,height:8,decoration:BoxDecoration(shape:BoxShape.circle,color:i==index?Colors.white:const Color(0xFF8290FF))))),TextButton(onPressed:()=>available(c,index==2?'/login':'/intro${index+2}'),child:const Text('Next',style:TextStyle(color:Colors.white,fontSize:18)))])]))])));
}
