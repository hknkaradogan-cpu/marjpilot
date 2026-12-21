import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() => runApp(const MarjPilotApp());

const navy = Color(0xFF101C2C);
const green = Color(0xFF10A779);
const bg = Color(0xFFF4F7F8);

class MarjPilotApp extends StatelessWidget {
  const MarjPilotApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'MarjPilot', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: green),
      cardTheme: CardThemeData(color: Colors.white, elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Color(0xFFE6ECEE))))),
    home: const HomePage());
}

class Job {
  Job(this.title, this.customer, this.person, this.time, this.status);
  String title, customer, person, time, status;
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  final names = ['Genel Bakış','İş Takibi','Müşteriler','Personel','Finans'];
  final customers = <String>['Mavi Plaza','Park Rezidans','Nova İş Merkezi','Güneş Apartmanı'];
  final people = <String>['Ayşe Yılmaz','Mehmet Demir','Fatma Kaya','Ali Çetin'];
  final jobs = <Job>[
    Job('Ofis genel temizliği','Mavi Plaza','Ayşe Yılmaz','09:00','Tamamlandı'),
    Job('Ortak alan temizliği','Park Rezidans','Mehmet Demir','10:30','Devam ediyor'),
    Job('Cam ve zemin temizliği','Nova İş Merkezi','Fatma Kaya','13:00','Bekliyor'),
    Job('Haftalık bakım temizliği','Güneş Apartmanı','Ali Çetin','15:00','Bekliyor'),
  ];
  double income = 30000, costs = 20500;
  final fmt = NumberFormat.currency(locale:'tr_TR',symbol:'₺',decimalDigits:0);

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 820;
    return Scaffold(
      appBar: AppBar(title: Row(children:[
        Container(width:36,height:36,decoration:BoxDecoration(color:navy,borderRadius:BorderRadius.circular(10)),child:const Icon(Icons.insights,color:Color(0xFF45D6A2))),
        const SizedBox(width:9),const Text('marj',style:TextStyle(color:navy,fontWeight:FontWeight.w900)),
        const Text('pilot',style:TextStyle(color:green,fontWeight:FontWeight.w900)),
      ]),actions:[IconButton(onPressed:()=>_msg('Bildirimler yakında aktif olacak.'),icon:const Icon(Icons.notifications_none)),const Padding(padding:EdgeInsets.only(right:16),child:CircleAvatar(backgroundColor:Color(0xFFE0F3EC),child:Text('MP',style:TextStyle(color:green))))]),
      drawer: wide ? null : Drawer(child:_nav()),
      body:SafeArea(bottom:true,child:Row(children:[if(wide) SizedBox(width:230,child:_nav()),Expanded(child:_page())])),
      floatingActionButton: tab==1||tab==2||tab==3 ? FloatingActionButton.extended(backgroundColor:green,foregroundColor:Colors.white,onPressed:_add,label:Text(tab==1?'Yeni görev':tab==2?'Müşteri ekle':'Personel ekle'),icon:const Icon(Icons.add)) : null,
    );
  }

  Widget _nav()=>Container(color:Colors.white,padding:const EdgeInsets.all(12),child:Column(children:[
    const Padding(padding:EdgeInsets.all(16),child:Text('İŞLETME YÖNETİMİ',style:TextStyle(color:Colors.blueGrey,fontSize:10,letterSpacing:1.2))),
    for(int i=0;i<names.length;i++) ListTile(selected:tab==i,selectedTileColor:const Color(0xFFE9F7F1),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(12)),leading:Icon([Icons.grid_view,Icons.task_alt,Icons.apartment,Icons.groups,Icons.account_balance_wallet][i],color:tab==i?green:Colors.blueGrey),title:Text(names[i],style:TextStyle(fontWeight:tab==i?FontWeight.bold:FontWeight.normal,color:navy)),onTap:(){setState(()=>tab=i);if(! (MediaQuery.sizeOf(context).width>820)) Navigator.pop(context);}),
    const Spacer(),Container(width:double.infinity,padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:bg,borderRadius:BorderRadius.circular(12)),child:const Text('MarjPilot MVP\nPrototip verilerle çalışır.',style:TextStyle(fontSize:12,color:Colors.blueGrey))),
  ]));

  Widget _page()=>SingleChildScrollView(padding:const EdgeInsets.fromLTRB(20,20,20,44),child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:1100),child:switch(tab){0=>_dashboard(),1=>_jobs(),2=>_customers(),3=>_people(),_=>_finance()}));
  Widget _heading(String t,String s)=>Padding(padding:const EdgeInsets.only(bottom:18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(t,style:const TextStyle(fontSize:25,fontWeight:FontWeight.w800,color:navy)),const SizedBox(height:5),Text(s,style:const TextStyle(color:Colors.blueGrey))]));
  Widget _metric(String label,String value,IconData icon,Color color,String foot)=>SizedBox(width:245,child:Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[Icon(icon,color:color),const Spacer(),Text(foot,style:const TextStyle(fontSize:10,color:Colors.blueGrey))]),const SizedBox(height:15),Text(value,style:const TextStyle(fontSize:23,fontWeight:FontWeight.w800,color:navy)),Text(label,style:const TextStyle(color:Colors.blueGrey,fontSize:12))]))));
  Widget _dashboard()=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    _heading('Genel Bakış','İşletmenizin bugünkü durumuna hoş geldiniz.'),
    Wrap(spacing:12,runSpacing:12,children:[
      _metric('Aylık gelir',fmt.format(income),Icons.trending_up,green,'Bu ay'),
      _metric('Toplam gider',fmt.format(costs),Icons.receipt_long,Colors.orange,'Bu ay'),
      _metric('Faaliyet kârı',fmt.format(income-costs),Icons.account_balance,navy,'KDV öncesi'),
      _metric('Tamamlanan işler',jobs.where((j)=>j.status=='Tamamlandı').length.toString()+' / '+jobs.length.toString(),Icons.task_alt,Colors.blue,'Bugün'),
    ]),
    const SizedBox(height:24),_section('Son görevler','Tümünü gör',()=>setState(()=>tab=1)),
    ...jobs.take(4).map(_jobTile),
    const SizedBox(height:20),_section('Hızlı işlemler',null,null),
    Wrap(spacing:8,children:[
      OutlinedButton.icon(onPressed:()=>setState(()=>tab=1),icon:const Icon(Icons.add_task),label:const Text('Görevler')),
      OutlinedButton.icon(onPressed:()=>setState(()=>tab=2),icon:const Icon(Icons.person_add),label:const Text('Müşteriler')),
      OutlinedButton.icon(onPressed:()=>setState(()=>tab=4),icon:const Icon(Icons.payments),label:const Text('Finans')),
    ])
  ]);
  Widget _section(String s,String? action,VoidCallback? cb)=>Row(children:[Text(s,style:const TextStyle(fontSize:16,fontWeight:FontWeight.bold,color:navy)),const Spacer(),if(action!=null)TextButton(onPressed:cb,child:Text(action))]);
  Widget _jobs()=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[_heading('İş Takibi','Görevleri planlayın ve tamamlanma durumunu izleyin.'),...jobs.map(_jobTile)]);
  Widget _jobTile(Job j)=>Card(child:ListTile(contentPadding:const EdgeInsets.symmetric(horizontal:14,vertical:6),leading:const CircleAvatar(backgroundColor:Color(0xFFE9F7F1),child:Icon(Icons.cleaning_services,color:green)),title:Text(j.title,style:const TextStyle(fontWeight:FontWeight.bold,color:navy)),subtitle:Text(j.customer+' • '+j.person+' • '+j.time,style:const TextStyle(fontSize:11)),trailing:PopupMenuButton<String>(onSelected:(v)=>setState(()=>j.status=v),itemBuilder:(_)=>['Bekliyor','Devam ediyor','Tamamlandı'].map((s)=>PopupMenuItem(value:s,child:Text(s))).toList(),child:_pill(j.status))));
  Widget _pill(String s){final c=s=='Tamamlandı'?green:s=='Devam ediyor'?Colors.orange:Colors.blueGrey;return Container(padding:const EdgeInsets.symmetric(horizontal:9,vertical:6),decoration:BoxDecoration(color:c.withOpacity(.1),borderRadius:BorderRadius.circular(20)),child:Text(s,style:TextStyle(color:c,fontSize:10,fontWeight:FontWeight.bold)));}
  Widget _customers()=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[_heading('Müşteriler','Hizmet verdiğiniz firma ve lokasyonları yönetin.'),...customers.map((s)=>Card(child:ListTile(leading:const CircleAvatar(backgroundColor:Color(0xFFE9F7F1),child:Icon(Icons.apartment,color:green)),title:Text(s),subtitle:const Text('Aktif müşteri'),trailing:IconButton(icon:const Icon(Icons.delete_outline),onPressed:()=>setState(()=>customers.remove(s))))))]);
  Widget _people()=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[_heading('Personel','Ekibinizi ve görev dağılımını yönetin.'),...people.map((s)=>Card(child:ListTile(leading:const CircleAvatar(backgroundColor:Color(0xFFE9F7F1),child:Icon(Icons.person,color:green)),title:Text(s),subtitle:const Text('Aktif personel'),trailing:IconButton(icon:const Icon(Icons.delete_outline),onPressed:()=>setState(()=>people.remove(s))))))]);
  Widget _finance()=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[_heading('Finans ve Kârlılık','Gelir ve giderlerinizi takip edin.'),_metric('Toplam gelir',fmt.format(income),Icons.trending_up,green,'Örnek veri'),const SizedBox(height:10),_metric('Toplam gider',fmt.format(costs),Icons.receipt_long,Colors.orange,'Örnek veri'),const SizedBox(height:10),_metric('Faaliyet kârı',fmt.format(income-costs),Icons.account_balance,navy,'KDV ve vergi öncesi'),const SizedBox(height:18),FilledButton.icon(onPressed:_addExpense,icon:const Icon(Icons.add),label:const Text('Gider kaydet')),const SizedBox(height:12),const Text('Bu sürümdeki finans rakamları örnektir; banka veya muhasebe verisi değildir.',style:TextStyle(color:Colors.blueGrey,fontSize:12))]);

  Future<void> _add()async{
    final c=TextEditingController();final label=tab==1?'Görev adı':tab==2?'Müşteri adı':'Personel adı';
    final value=await showDialog<String>(context:context,builder:(ctx)=>AlertDialog(title:Text(label),content:TextField(controller:c,autofocus:true,decoration:InputDecoration(hintText:label)),actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('Vazgeç')),FilledButton(onPressed:()=>Navigator.pop(ctx,c.text.trim()),child:const Text('Kaydet'))]));
    if(value==null||value.isEmpty)return;
    setState(() { if(tab==1) jobs.insert(0,Job(value,customers.isEmpty?'Müşteri seçilmedi':customers.first,people.isEmpty?'Atanmadı':people.first,TimeOfDay.now().format(context),'Bekliyor')); if(tab==2) customers.add(value); if(tab==3) people.add(value); });
  }
  Future<void> _addExpense()async{
    final c=TextEditingController();final v=await showDialog<String>(context:context,builder:(ctx)=>AlertDialog(title:const Text('Yeni gider'),content:TextField(controller:c,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Tutar (TL)')),actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('Vazgeç')),FilledButton(onPressed:()=>Navigator.pop(ctx,c.text),child:const Text('Kaydet'))]));
    final n=double.tryParse((v??'').replaceAll(',','.'));if(n!=null&&n>0)setState(()=>costs+=n);
  }
  void _msg(String s)=>ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(s)));
}
