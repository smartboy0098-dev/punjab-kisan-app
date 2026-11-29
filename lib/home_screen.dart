import 'dart:async';
import 'package:flutter/material.dart';
import 'ai_chat_screen.dart';
import 'khata_screen.dart';
import 'marketplace_screen.dart';
import 'mandi_weather_screen.dart';
import 'crop_doctor_screen.dart';
import 'transport_screen.dart';
import 'online_shop_screen.dart';
import 'main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int _nav = 0;
  void _info(String title) => showDialog(context: context, builder: (c)=>AlertDialog(title:Text(title),content:const Text('This section is part of the Punjab Kisan home redesign preview. Its dedicated feature workflow will be connected separately.'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('OK'))]));
  void _go(Widget screen)=>Navigator.push(context,MaterialPageRoute(builder:(_)=>screen));
  @override
  Widget build(BuildContext context) {
    final w=MediaQuery.of(context).size.width;
    return Scaffold(backgroundColor:const Color(0xfff2f8f3),
      appBar:PreferredSize(preferredSize:const Size.fromHeight(66),child:AppBar(backgroundColor:const Color(0xff075b27),foregroundColor:Colors.white,elevation:0,
        leading:IconButton(icon:const Icon(Icons.menu),onPressed:()=>_info('Menu')),
        title:Row(children:[const Icon(Icons.eco,size:30,color:Color(0xffb5ee47)),const SizedBox(width:8),Flexible(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Punjab Kisan',style:TextStyle(fontWeight:FontWeight.bold,fontSize:18)),Text('Farmer Portal',style:TextStyle(fontSize:10,color:Colors.white70))]))]),
        actions:[TextButton(onPressed:()=>_info('Language'),child:const Text('ਪੰਜਾਬੀ / English',style:TextStyle(color:Colors.white,fontSize:11))),IconButton(onPressed:()=>_info('Notifications'),icon:const Icon(Icons.notifications)),IconButton(onPressed:()=>_info('Profile'),icon:const Icon(Icons.person)),IconButton(onPressed:()=>_info('Legal Support'),icon:const Icon(Icons.balance)),IconButton(onPressed:()=>Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const SignUpScreen())),icon:const Icon(Icons.logout))],
      )),
      body:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(10,10,10,18),child:Column(children:[
        _academyBanner(),
        const SizedBox(height:9),
        _weatherMandi(),
        const SizedBox(height:10),
        GridView.count(crossAxisCount:4,shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisSpacing:6,mainAxisSpacing:6,childAspectRatio:w/4/105,children:[
          _quick(Icons.notifications_active,'Reminders',const Color(0xffffa000),()=>_info('Reminders')),
          _quick(Icons.calendar_month,"Today's Tasks",Colors.green,()=>_info("Today's Tasks")),
          _quick(Icons.add_circle,'New Entry',Colors.teal,()=>_info('New Entry')),
          _quick(Icons.bar_chart,'Quick Report',Colors.blue,()=>_info('Quick Report')),
        ]),
        const SizedBox(height:14),_sectionTitle('🌿  ਮੁੱਖ ਸੇਵਾਵਾਂ / Main Services'),
        const SizedBox(height:8),
        GridView.count(crossAxisCount:3,shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisSpacing:7,mainAxisSpacing:8,childAspectRatio:1.16,children:[
          _service(Icons.grass,'ਮੇਰਾ ਖੇਤ','My Farm',const Color(0xffe3f8dd),Colors.green,()=>_info('My Farm')),
          _service(Icons.school,'ਕਿਸਾਨ ਅਕੈਡਮੀ','Kisan Academy',const Color(0xffeee6ff),Colors.deepPurple,()=>_info('Kisan Academy')),
          _service(Icons.shopping_bag,'ਮਾਰਕੀਟਪਲੇਸ','Marketplace',const Color(0xffffefd8),Colors.orange,()=>_go(const MarketplaceScreen())),
          _service(Icons.cloud,'ਮੰਡੀ ਤੇ ਮੌਸਮ','Mandi & Weather',const Color(0xffdff3ff),Colors.blue,()=>_go(const MandiWeatherScreen())),
          _service(Icons.storefront,'ਆਨਲਾਈਨ ਸਟੋਰ','Online Store',const Color(0xffffe3ec),Colors.pink,()=>_go(const OnlineShopScreen())),
          _service(Icons.menu_book,'ਕਿਸਾਨ ਖਾਤਾ','Kisan Khata',const Color(0xfffff3d5),Colors.brown,()=>_go(const KhataScreen())),
          _service(Icons.gavel,'ਬੋਲੀ / ਨਿਲਾਮੀ','Boli / Live Lots',const Color(0xffe4ebff),Colors.indigo,()=>_info('Boli / Live Lots')),
          _service(Icons.local_grocery_store,'ਤਾਜ਼ਾ ਉਤਪਾਦ','Fresh Products',const Color(0xffe1f8e5),Colors.green,()=>_info('Fresh Products')),
          _service(Icons.pets,'ਪਸ਼ੂ ਸਲਾਹ','Animal Care',const Color(0xffffe5e9),Colors.red,()=>_info('Animal Care')),
          _service(Icons.delivery_dining,'ਡਿਲਿਵਰੀ','Delivery',const Color(0xffeae5ff),Colors.deepPurple,()=>_info('Delivery')),
          _service(Icons.local_shipping,'ਟਰਾਂਸਪੋਰਟ','Transport',const Color(0xffe1f6ff),Colors.blueGrey,()=>_go(const TransportScreen())),
          _service(Icons.campaign,'ਵਿਗਿਆਪਨ ਪੋਰਟਲ','Ad Portal',const Color(0xffffe6f5),Colors.purple,()=>_info('Ad Portal')),
        ]),
        const SizedBox(height:12),
        _moreServices(),
        const SizedBox(height:10),
        _cropDoctor(),
        const SizedBox(height:10),
        InkWell(onTap:()=>_go(const AiChatScreen()),child:Container(padding:const EdgeInsets.symmetric(horizontal:14,vertical:12),decoration:BoxDecoration(color:const Color(0xffe3f6e4),borderRadius:BorderRadius.circular(18)),child:Row(children:[const Icon(Icons.headset_mic,color:Colors.green,size:32),const SizedBox(width:12),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('ਚੈਟ / ਸਹਾਇਤਾ',style:TextStyle(fontWeight:FontWeight.bold)),Text('Chat & Support • Ask Experts',style:TextStyle(fontSize:12))])),const Icon(Icons.arrow_circle_right,color:Colors.green)]))),
      ])),
      bottomNavigationBar:Container(padding:const EdgeInsets.only(top:8,bottom:8),decoration:const BoxDecoration(color:Color(0xff075b27),borderRadius:BorderRadius.vertical(top:Radius.circular(22))),child:Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:[
        _navItem(Icons.home,'Home',0),_navItem(Icons.spa,'My Farm',1),
        InkWell(onTap:()=>_info('New Entry'),child:Container(width:52,height:52,decoration:const BoxDecoration(color:Color(0xffb6ed3d),shape:BoxShape.circle),child:const Icon(Icons.add,color:Color(0xff075b27),size:30))),
        _navItem(Icons.analytics,'Reports',3),_navItem(Icons.person,'Profile',4)
      ])));
  }
  Widget _navItem(IconData i,String label,int n)=>InkWell(onTap:()=>setState(()=>_nav=n),child:Padding(padding:const EdgeInsets.symmetric(horizontal:9,vertical:4),child:Column(mainAxisSize:MainAxisSize.min,children:[Icon(i,color:_nav==n?const Color(0xffb6ed3d):Colors.white,size:23),Text(label,style:TextStyle(color:Colors.white,fontSize:11,fontWeight:_nav==n?FontWeight.bold:FontWeight.normal))]))));
  Widget _academyBanner()=>Container(height:150,width:double.infinity,decoration:BoxDecoration(borderRadius:BorderRadius.circular(22),gradient:const LinearGradient(colors:[Color(0xffb9e7a4),Color(0xffe6f5d4),Color(0xff61a743)])),clipBehavior:Clip.antiAlias,child:Stack(children:[Positioned(right:-10,bottom:-4,child:Icon(Icons.agriculture,size:100,color:Colors.green.withValues(alpha:.28))),Positioned(left:12,top:10,child:Icon(Icons.eco,size:65,color:Colors.green.shade800)),Center(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[const Text('Kisan Academy',style:TextStyle(fontSize:25,fontWeight:FontWeight.w900,color:Color(0xff124b1f))),const Text('ਕਿਸਾਨ ਅਕੈਡਮੀ',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold,color:Color(0xff124b1f))),const SizedBox(height:5),Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:4),decoration:BoxDecoration(color:Colors.white.withValues(alpha:.75),borderRadius:BorderRadius.circular(20)),child:const Text('Training  •  Expert Guidance  •  Certification',style:TextStyle(fontSize:10,fontWeight:FontWeight.w600)))])),const Positioned(right:12,top:10,child:Text('🌾  Learn\n      Grow\n      Earn',style:TextStyle(fontSize:16,fontWeight:FontWeight.bold,color:Color(0xff1b5323))))]));
  Widget _weatherMandi()=>Container(padding:const EdgeInsets.symmetric(vertical:12,horizontal:10),decoration:BoxDecoration(color:const Color(0xff08743b),borderRadius:BorderRadius.circular(20),boxShadow:[BoxShadow(color:Colors.green.withValues(alpha:.15),blurRadius:6)]),child:Row(children:[Expanded(child:Row(children:[const Icon(Icons.wb_cloudy,color:Colors.yellow,size:35),const SizedBox(width:8),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('ਮੌਸਮ / Weather',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:12)),Text('14°C  •  Clear',style:TextStyle(color:Colors.white,fontSize:16,fontWeight:FontWeight.bold))]))])),Container(width:1,height:45,color:Colors.white38),Expanded(child:Row(children:[const Icon(Icons.grain,color:Color(0xffe6c94b),size:34),const SizedBox(width:7),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('ਮੰਡੀ ਭਾਵ / Mandi',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:12)),Text('Wheat  ₹2,900',style:TextStyle(color:Colors.white,fontSize:12)),Text('Paddy  •  View rates',style:TextStyle(color:Colors.white70,fontSize:10))])),const Icon(Icons.chevron_right,color:Colors.white,size:25)]))]));
  Widget _quick(IconData i,String t,Color c,VoidCallback tap)=>InkWell(onTap:tap,child:Container(padding:const EdgeInsets.symmetric(vertical:7,horizontal:3),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(16),boxShadow:[BoxShadow(color:Colors.black.withValues(alpha:.06),blurRadius:4)]),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(i,color:c,size:29),const SizedBox(height:5),Text(t,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:11),textAlign:TextAlign.center,maxLines:2)])));
  Widget _sectionTitle(String t)=>Row(children:[const Expanded(child:Divider(color:Colors.green,thickness:2)),Padding(padding:const EdgeInsets.symmetric(horizontal:7),child:Text(t,style:const TextStyle(fontWeight:FontWeight.bold,color:Color(0xff175d2b),fontSize:14))),const Expanded(child:Divider(color:Colors.green,thickness:2))]);
  Widget _service(IconData i,String p,String e,Color bg,Color c,VoidCallback tap)=>InkWell(onTap:tap,child:Container(padding:const EdgeInsets.symmetric(horizontal:6,vertical:8),decoration:BoxDecoration(color:bg,borderRadius:BorderRadius.circular(17),border:Border.all(color:Colors.white),boxShadow:[BoxShadow(color:Colors.black.withValues(alpha:.10),blurRadius:5,offset:const Offset(0,2))]),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(i,size:36,color:c),const SizedBox(height:5),Text(p,style:TextStyle(fontWeight:FontWeight.bold,fontSize:12,color:c),textAlign:TextAlign.center,maxLines:1,overflow:TextOverflow.ellipsis),Text(e,style:const TextStyle(fontSize:11,color:Colors.black87),textAlign:TextAlign.center,maxLines:1,overflow:TextOverflow.ellipsis)])));
  Widget _moreServices()=>Container(padding:const EdgeInsets.all(9),decoration:BoxDecoration(color:const Color(0xffe6f5e7),borderRadius:BorderRadius.circular(20)),child:Column(children:[_sectionTitle('▦  ਹੋਰ ਸੇਵਾਵਾਂ / More Services'),const SizedBox(height:8),GridView.count(crossAxisCount:4,shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisSpacing:5,mainAxisSpacing:6,childAspectRatio:.86,children:[_service(Icons.science,'ਮਿੱਟੀ ਜਾਂਚ','Soil Test',Colors.white,Colors.green,()=>_info('Soil Test')),_service(Icons.pets,'ਡੈਅਰੀ ਮੈਨੇਜਰ','Dairy Manager',Colors.white,Colors.brown,()=>_info('Dairy Manager')),_service(Icons.agriculture,'ਖੇਤੀ ਸੇਵਾ','Farm Services',Colors.white,Colors.green,()=>_info('Farm Services')),_service(Icons.account_balance,'ਸਰਕਾਰੀ ਸਕੀਮਾਂ','Govt. Schemes',Colors.white,Colors.brown,()=>_info('Government Schemes')),_service(Icons.groups,'ਕਿਸਾਨ ਨੈੱਟਵਰਕ','Kisan Network',Colors.white,Colors.green,()=>_info('Kisan Network')),_service(Icons.calculate,'ਫਾਰਮ ਕੈਲਕੁਲੇਟਰ','Farm Calculator',Colors.white,Colors.green,()=>_info('Farm Calculator'))])]));
  Widget _cropDoctor()=>Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xffdff5d9),Color(0xffb7e7a5)]),borderRadius:BorderRadius.circular(18)),child:Row(children:[const Icon(Icons.local_florist,size:42,color:Colors.green),const SizedBox(width:10),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('AI ਫਸਲ ਡਾਕਟਰ / Crop Doctor',style:TextStyle(fontWeight:FontWeight.bold,fontSize:13)),Text('Upload crop photo for diagnosis',style:TextStyle(fontSize:11))])),ElevatedButton.icon(onPressed:()=>_go(const CropDoctorScreen()),icon:const Icon(Icons.camera_alt,size:17),label:const Text('Photo'))]));
}
