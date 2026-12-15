
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const purple = Color(0xFF6541A5), lilac = Color(0xFFF1ECFA), ink = Color(0xFF252033), paper = Color(0xFFFAF9FC), mint = Color(0xFF3A9C7A), gold = Color(0xFFE2A83B);
void main() => runApp(const HafidhApp());

class HafidhApp extends StatelessWidget {
  const HafidhApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    title: 'حافظ | HAFIDH', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: purple), scaffoldBackgroundColor: paper, fontFamily: 'Arial'),
    home: const Shell(),
  );
}

class Data extends ChangeNotifier {
  int xp=0, streak=0, page=1, lessons=0; bool reminders=true;
  Future<void> load() async { final p=await SharedPreferences.getInstance(); xp=p.getInt('xp')??0; streak=p.getInt('streak')??0; page=p.getInt('page')??1; lessons=p.getInt('lessons')??0; reminders=p.getBool('reminders')??true; notifyListeners(); }
  Future<void> savePage(int n) async { page=n; final p=await SharedPreferences.getInstance(); await p.setInt('page',n); notifyListeners(); }
  Future<void> done() async { xp+=25; lessons++; if(streak==0) streak=1; final p=await SharedPreferences.getInstance(); await p.setInt('xp',xp); await p.setInt('lessons',lessons); await p.setInt('streak',streak); notifyListeners(); }
  Future<void> setReminder(bool v) async { reminders=v; final p=await SharedPreferences.getInstance(); await p.setBool('reminders',v); notifyListeners(); }
}
final data=Data();

class Shell extends StatefulWidget { const Shell({super.key}); @override State<Shell> createState()=>_ShellState(); }
class _ShellState extends State<Shell> {
  int tab=0;
  @override void initState(){super.initState();data.load();}
  @override Widget build(BuildContext context)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(
    body:SafeArea(child:[const Home(),const PathPage(),const ReviewPage(),const ProgressPage()][tab]),
    bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),backgroundColor:Colors.white,indicatorColor:lilac,destinations:const[
      NavigationDestination(icon:Icon(Icons.home_outlined),selectedIcon:Icon(Icons.home),label:'الرئيسية'),
      NavigationDestination(icon:Icon(Icons.route_outlined),selectedIcon:Icon(Icons.route),label:'المسار'),
      NavigationDestination(icon:Icon(Icons.replay_circle_filled_outlined),selectedIcon:Icon(Icons.replay_circle_filled),label:'المراجعة'),
      NavigationDestination(icon:Icon(Icons.insights_outlined),selectedIcon:Icon(Icons.insights),label:'إنجازي'),
    ]),
  ));
}

class Home extends StatelessWidget { const Home({super.key});
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:data,builder:(context,_)=>ListView(padding:const EdgeInsets.all(18),children:[
    Row(children:[Container(width:48,height:48,decoration:BoxDecoration(gradient:const LinearGradient(colors:[purple,Color(0xFF9A7BD1)]),borderRadius:BorderRadius.circular(16)),child:const Icon(Icons.auto_stories,color:Colors.white,size:28)),const SizedBox(width:10),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('حافظ',style:TextStyle(fontSize:25,fontWeight:FontWeight.w900,color:ink)),Text('HAFIDH • رحلة متدرجة لإتقان الحفظ',style:TextStyle(fontSize:11,color:Colors.black54))])),IconButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const SettingsPage())),icon:const Icon(Icons.settings_outlined,color:purple))]),
    const SizedBox(height:20),
    Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF7654B5),Color(0xFF493078)]),borderRadius:BorderRadius.circular(25)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      const Text('خطوة ثابتة كل يوم',style:TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.w900)),
      const SizedBox(height:6),const Text('احفظ بتدرّج، استرجع بوعي، وراجع في الوقت المناسب.',style:TextStyle(color:Colors.white70,height:1.6)),
      const SizedBox(height:18),Row(children:[_metric(Icons.bolt,'${data.xp} XP','النقاط'),const SizedBox(width:8),_metric(Icons.local_fire_department,'${data.streak}','سلسلة الأيام'),const SizedBox(width:8),_metric(Icons.school,'${data.lessons}','دروس مكتملة')])
    ])),
    const SizedBox(height:20),Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[const Text('تابع رحلتك',style:TextStyle(fontSize:20,fontWeight:FontWeight.w900,color:ink)),TextButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const PagePicker())),child:const Text('اختيار صفحة'))]),
    Card(color:Colors.white,elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20),side:const BorderSide(color:Color(0xFFEAE5F2))),child:ListTile(leading:const CircleAvatar(backgroundColor:lilac,child:Icon(Icons.menu_book,color:purple)),title:const Text('جلسة الحفظ التالية',style:TextStyle(fontWeight:FontWeight.w900)),subtitle:Text('صفحة ${data.page} • أربع مراحل تعليمية'),trailing:const Icon(Icons.play_circle_fill,color:purple,size:34),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>Lesson(page:data.page))))),
    const SizedBox(height:18),const Text('جلسة اليوم المقترحة',style:TextStyle(fontSize:18,fontWeight:FontWeight.w900)),
    _task(Icons.psychology_alt,'مفتاح التخيّل المكتوب','مفاتيح لفظية تربط المعاني في الذهن',purple),_task(Icons.headphones,'استماع وتركيز','استمع إلى تلاوة موثوقة وتابع من المصحف',mint),_task(Icons.quiz,'اختبار الاسترجاع','استدعِ ما حفظته قبل إعادة النظر',gold),
    const SizedBox(height:16),const Notice(text:'ضبط نص المصحف والرواية والتفسير والتسجيلات الصوتية شرط أساسي قبل الإطلاق. مفاتيح التخيّل وسائل مساعدة للحفظ وليست تفسيرًا.'),
  ])); }
Widget _metric(IconData i,String v,String l)=>Expanded(child:Container(padding:const EdgeInsets.all(9),decoration:BoxDecoration(color:Colors.white.withOpacity(.13),borderRadius:BorderRadius.circular(14)),child:Column(children:[Icon(i,color:const Color(0xFFFFD887)),Text(v,style:const TextStyle(color:Colors.white,fontWeight:FontWeight.w900)),Text(l,style:const TextStyle(color:Colors.white70,fontSize:9))])));
Widget _task(IconData i,String t,String s,Color c)=>Card(color:Colors.white,elevation:0,child:ListTile(leading:CircleAvatar(backgroundColor:c.withOpacity(.12),child:Icon(i,color:c)),title:Text(t,style:const TextStyle(fontWeight:FontWeight.w800)),subtitle:Text(s,style:const TextStyle(fontSize:11))));
class Notice extends StatelessWidget {final String text;const Notice({super.key,required this.text});@override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:lilac,borderRadius:BorderRadius.circular(16)),child:Text(text,style:const TextStyle(height:1.7,fontSize:11,color:ink)));}

class PathPage extends StatelessWidget {const PathPage({super.key});@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[
const Text('مسار التعلّم',style:TextStyle(fontSize:25,fontWeight:FontWeight.w900)),const Text('أربع مراحل قصيرة لكل جلسة، من التعرّف إلى الإتقان.',style:TextStyle(color:Colors.black54,height:1.6)),
_step('01','التعرّف والتثبيت','قراءة واعية وتقسيم المقطع لوحدات قصيرة',Icons.menu_book,mint),
_step('02','التصوير الذهني المكتوب','مفاتيح لفظية متسلسلة، لا تُقدَّم كتفسير',Icons.psychology_alt,purple),
_step('03','الحفظ التراكمي','استرجاع الآية ثم وصلها بما قبلها',Icons.link,Colors.blue),
_step('04','اختبار الإتقان','تسميع ومراجعة الأخطاء وتحديد مواضع الضعف',Icons.workspace_premium,gold),
FilledButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const PagePicker())),icon:const Icon(Icons.add),label:const Text('ابدأ صفحة جديدة'),style:FilledButton.styleFrom(backgroundColor:purple,padding:const EdgeInsets.all(15)))
]);}
Widget _step(String n,String t,String d,IconData i,Color c)=>Card(color:Colors.white,elevation:0,child:ListTile(leading:CircleAvatar(backgroundColor:c.withOpacity(.12),child:Icon(i,color:c)),title:Text('المرحلة $n • $t',style:const TextStyle(fontWeight:FontWeight.w900)),subtitle:Text(d,style:const TextStyle(fontSize:11))));
class PagePicker extends StatefulWidget {const PagePicker({super.key});@override State<PagePicker> createState()=>_PagePickerState();}
class _PagePickerState extends State<PagePicker>{late final c=TextEditingController(text:data.page.toString());String mode='حفظ جديد';@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('اختيار صفحة المصحف')),body:ListView(padding:const EdgeInsets.all(20),children:[
const Notice(text:'أدخل رقم الصفحة كما يظهر في طبعة المصحف المعتمدة لديك. يجب تثبيت طبعة محددة ورواية معتمدة قبل تفعيل النصوص القرآنية داخل التطبيق.'),
const SizedBox(height:18),const Text('رقم الصفحة',style:TextStyle(fontWeight:FontWeight.bold)),TextField(controller:c,keyboardType:TextInputType.number,textAlign:TextAlign.center,decoration:const InputDecoration(hintText:'1 – 604',border:OutlineInputBorder())),
const SizedBox(height:18),const Text('نوع الجلسة',style:TextStyle(fontWeight:FontWeight.bold)),Wrap(spacing:8,children:['حفظ جديد','مراجعة','تثبيت'].map((v)=>ChoiceChip(label:Text(v),selected:mode==v,onSelected:(_)=>setState(()=>mode=v))).toList()),
const SizedBox(height:22),FilledButton(onPressed:()async{final n=int.tryParse(c.text);if(n==null||n<1||n>604){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('أدخل رقمًا بين 1 و604')));return;}await data.savePage(n);if(context.mounted)Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>Lesson(page:n)));},style:FilledButton.styleFrom(backgroundColor:purple,padding:const EdgeInsets.all(15)),child:const Text('إنشاء جلسة التعلّم'))
]));}

class Lesson extends StatefulWidget {final int page;const Lesson({super.key,required this.page});@override State<Lesson> createState()=>_LessonState();}
class _LessonState extends State<Lesson>{int step=0,answer=-1;bool done=false;final names=['التعرّف على المقطع','مفتاح التخيّل المكتوب','الاسترجاع النشط','تحدّي الإتقان'];@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('جلسة الحفظ'),actions:[Padding(padding:const EdgeInsets.all(14),child:Text('صفحة ${widget.page}',style:const TextStyle(color:purple,fontWeight:FontWeight.bold)))]),body:SafeArea(child:done?_success():Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Text('المرحلة ${step+1} من 4',style:const TextStyle(color:purple,fontWeight:FontWeight.bold)),const Text('5–8 دقائق',style:TextStyle(color:Colors.black45))]),const SizedBox(height:8),LinearProgressIndicator(value:(step+1)/4,color:purple,backgroundColor:lilac,minHeight:8),const SizedBox(height:22),Text(names[step],style:const TextStyle(fontSize:23,fontWeight:FontWeight.w900)),const SizedBox(height:14),Expanded(child:_body()),FilledButton(onPressed:step==2&&answer!=1?null:(){if(step<3){setState(() { step++; answer=-1; });}else{data.done().then((_){if(mounted)setState(()=>done=true);});}},style:FilledButton.styleFrom(backgroundColor:purple,padding:const EdgeInsets.all(15)),child:Text(step==3?'إنهاء الجلسة +25 XP':'متابعة'))
]))));}
Widget _body(){if(step==0)return const Notice(text:'ابدأ من المصحف المعتمد، واقرأ المقطع بتأنٍّ، وقسّمه إلى وحدات قصيرة. في النسخة الرسمية سيُحمّل نص الصفحة من قاعدة قرآنية موثقة بعد تحديد طبعة المصحف والرواية ومراجعتها.');if(step==1)return ListView(children:const[
Notice(text:'التصوير الذهني المكتوب: مفتاح لفظي موجز يذكّرك بتسلسل المعاني، فتستحضره أثناء التسميع. هو وسيلة تذكّر وليس تفسيرًا ولا بديلًا عن كتب التفسير المعتمدة.'),
SizedBox(height:12),Notice(text:'طريقة الربط: ابدأ بمفتاح الآية الأولى، واجعل نهاية المفتاح تفتح باب تذكّر الآية التالية. كرر السلسلة ذهنيًا ثم سمّع من حفظك.'),
SizedBox(height:12),Notice(text:'ضابط شرعي: لا تُنشأ مشاهد للغيب أو للذات الإلهية، ولا تُضاف أحداث على أنها معنى للآية. تُراجع المفاتيح من مختصين قبل نشرها.')
]);if(step==2)return ListView(children:[
const Text('ما أفضل خطوة بعد قراءة المقطع بتأنٍّ؟',style:TextStyle(fontSize:18,fontWeight:FontWeight.w900,height:1.6)),
...['إعادة القراءة بسرعة دون توقف','إغلاق المصحف ومحاولة الاسترجاع ثم التحقق','تجاوز المراجعة مباشرة'].asMap().entries.map((e)=>Padding(padding:const EdgeInsets.only(top:10),child:OutlinedButton(onPressed:()=>setState(()=>answer=e.key),style:OutlinedButton.styleFrom(backgroundColor:answer==e.key?lilac:Colors.white,side:BorderSide(color:answer==e.key?purple:Colors.black12),padding:const EdgeInsets.all(14)),child:Text(e.value,style:const TextStyle(color:ink))))),
if(answer!=-1)Text(answer==1?'إجابة صحيحة، أحسنت!':'حاول مرة أخرى؛ الاسترجاع النشط يساعد على تثبيت الحفظ.',style:TextStyle(color:answer==1?mint:Colors.deepOrange,fontWeight:FontWeight.bold))
]);return const Notice(text:'سمّع المقطع دون النظر إلى المصحف، ثم افتحه وصحّح بنفسك. سجّل مواضع التردد لتظهر في قائمة المراجعة. في هذا النموذج لا يوجد تسجيل صوتي أو تصحيح آلي.');}
Widget _success()=>Center(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[const Icon(Icons.stars_rounded,color:gold,size:86),const Text('أتممت جلسة التعلّم',style:TextStyle(fontSize:23,fontWeight:FontWeight.w900)),const Text('+25 XP',style:TextStyle(color:purple,fontSize:22,fontWeight:FontWeight.bold)),const SizedBox(height:20),FilledButton(onPressed:()=>Navigator.pop(context),child:const Text('العودة'))]));}

class ReviewPage extends StatelessWidget {const ReviewPage({super.key});@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[
const Text('مركز المراجعة',style:TextStyle(fontSize:25,fontWeight:FontWeight.w900)),const Text('المراجعة جزء أساسي من الحفظ وليست مرحلة إضافية.',style:TextStyle(color:Colors.black54,height:1.6)),const SizedBox(height:16),
const _Review(day:'اليوم',title:'مراجعة قريبة',desc:'استرجاع المقطع بعد جلسة الحفظ',color:mint),const _Review(day:'غدًا',title:'مراجعة تثبيت',desc:'استدعاء من الذاكرة ثم التحقق من المصحف',color:purple),const _Review(day:'بعد 7 أيام',title:'مراجعة دورية',desc:'اختبار الاستمرارية وربط المقاطع',color:gold),const SizedBox(height:12),const Notice(text:'هذه المواعيد توضيحية في النموذج. ستصبح شخصية وفق مستوى الإتقان ونتائج الاسترجاع بعد تطوير محرك التكرار المتباعد.')
]);}
class _Review extends StatelessWidget{final String day,title,desc;final Color color;const _Review({required this.day,required this.title,required this.desc,required this.color});@override Widget build(BuildContext context)=>Card(color:Colors.white,elevation:0,child:ListTile(leading:CircleAvatar(backgroundColor:color.withOpacity(.12),child:Text(day.substring(0,1),style:TextStyle(color:color,fontWeight:FontWeight.bold))),title:Text('$day • $title',style:const TextStyle(fontWeight:FontWeight.w900)),subtitle:Text(desc,style:const TextStyle(fontSize:11))));}

class ProgressPage extends StatelessWidget{const ProgressPage({super.key});@override Widget build(BuildContext context)=>AnimatedBuilder(animation:data,builder:(context,_)=>ListView(padding:const EdgeInsets.all(18),children:[
const Text('إنجازي',style:TextStyle(fontSize:25,fontWeight:FontWeight.w900)),const Text('مؤشرات تساعد المتعلم على متابعة تقدمه.',style:TextStyle(color:Colors.black54)),const SizedBox(height:16),
GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:1.5,children:[
_metricTile('النقاط المكتسبة','${data.xp}',Icons.bolt,gold),_metricTile('الدروس المكتملة','${data.lessons}',Icons.school,purple),_metricTile('سلسلة المواظبة','${data.streak} يوم',Icons.local_fire_department,Colors.deepOrange),_metricTile('صفحة مختارة','${data.page}',Icons.menu_book,mint)]),
const SizedBox(height:16),const Notice(text:'في النسخة الكاملة، يعرض هذا القسم دقة الاسترجاع، مواضع التعثر، انتظام الجلسات، وتطور الأداء عبر الزمن. لا تُحتسب الصفحة متقنة إلا بعد تحقق معيار إتقان معتمد.')
]));}
Widget _metricTile(String t,String v,IconData i,Color c)=>Container(padding:const EdgeInsets.all(13),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17),border:Border.all(color:const Color(0xFFECE7F3))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Icon(i,color:c),Text(v,style:const TextStyle(fontSize:22,fontWeight:FontWeight.w900)),Text(t,style:const TextStyle(fontSize:11,color:Colors.black54))]));}

class SettingsPage extends StatelessWidget{const SettingsPage({super.key});@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('الإعدادات')),body:AnimatedBuilder(animation:data,builder:(context,_)=>ListView(children:[
const ListTile(leading:Icon(Icons.language,color:purple),title:Text('اللغة'),subtitle:Text('العربية أولًا • الفرنسية والإنجليزية ضمن خارطة التطوير')),
SwitchListTile(value:data.reminders,onChanged:data.setReminder,activeColor:purple,secondary:const Icon(Icons.notifications_active_outlined,color:purple),title:const Text('تفضيل التذكير اليومي'),subtitle:const Text('التنبيهات الفعلية تحتاج إضافة خدمة إشعارات')),
const ListTile(leading:Icon(Icons.privacy_tip_outlined,color:purple),title:Text('الخصوصية'),subtitle:Text('بيانات النموذج تحفظ محليًا؛ لا توجد حسابات أو مزامنة سحابية مفعّلة.')),
const ListTile(leading:Icon(Icons.verified_outlined,color:purple),title:Text('المراجعة والاعتماد'),subtitle:Text('يلزم اعتماد نص المصحف والرواية والتفسير والمحتوى التربوي والصوتي من مختصين قبل النشر الرسمي.')),
const ListTile(leading:Icon(Icons.info_outline,color:purple),title:Text('عن حافظ'),subtitle:Text('نموذج أولي تعليمي قابل للتطوير • HAFIDH'))
])));}
