import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const purple = Color(0xFF6541A5);
const pale = Color(0xFFF1ECFA);

void main() => runApp(const HafidhApp());

class HafidhApp extends StatelessWidget {
  const HafidhApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'حافظ | HAFIDH',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
        scaffoldBackgroundColor: const Color(0xFFFAF9FC),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;
  int _xp = 0;
  int _page = 1;
  int _lessons = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _xp = prefs.getInt('xp') ?? 0;
      _page = prefs.getInt('page') ?? 1;
      _lessons = prefs.getInt('lessons') ?? 0;
    });
  }

  Future<void> _savePage(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('page', value);
    if (!mounted) return;
    setState(() => _page = value);
  }

  Future<void> _completeLesson() async {
    final prefs = await SharedPreferences.getInstance();
    _xp += 25;
    _lessons += 1;
    await prefs.setInt('xp', _xp);
    await prefs.setInt('lessons', _lessons);
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _homeTab(),
      _pathTab(),
      _reviewTab(),
      _progressTab(),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: pages[_tab]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (value) => setState(() => _tab = value),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.route_outlined), label: 'المسار'),
            NavigationDestination(icon: Icon(Icons.replay_outlined), label: 'المراجعة'),
            NavigationDestination(icon: Icon(Icons.insights_outlined), label: 'إنجازي'),
          ],
        ),
      ),
    );
  }

  Widget _homeTab() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Row(
          children: [
            CircleAvatar(
              backgroundColor: purple,
              child: Icon(Icons.auto_stories, color: Colors.white),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('حافظ', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                Text('HAFIDH • رحلة متدرجة لإتقان الحفظ'),
              ],
            ),
          ],
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF7654B5), Color(0xFF493078)]),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('خطوة ثابتة كل يوم',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('احفظ بتدرّج، استرجع بوعي، وراجع في الوقت المناسب.',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 18),
              Row(
                children: [
                  _metric('$_xp XP', 'النقاط'),
                  const SizedBox(width: 8),
                  _metric('$_lessons', 'دروس مكتملة'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text('تابع رحلتك', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: const Icon(Icons.menu_book, color: purple),
            title: const Text('جلسة الحفظ التالية'),
            subtitle: Text('صفحة $_page • أربع مراحل تعليمية'),
            trailing: const Icon(Icons.play_circle_fill, color: purple, size: 34),
            onTap: _choosePage,
          ),
        ),
        const SizedBox(height: 18),
        const Text('جلسة اليوم المقترحة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const ListTile(
          leading: Icon(Icons.psychology_alt, color: purple),
          title: Text('التصوير الذهني المكتوب'),
          subtitle: Text('مفاتيح لفظية تربط تسلسل المعاني في الذهن'),
        ),
        const ListTile(
          leading: Icon(Icons.headphones, color: Colors.teal),
          title: Text('الاستماع والتركيز'),
          subtitle: Text('ميزة الصوت تحتاج ربط تسجيلات موثوقة في مرحلة لاحقة'),
        ),
        const ListTile(
          leading: Icon(Icons.quiz, color: Colors.orange),
          title: Text('اختبار الاسترجاع'),
          subtitle: Text('استدعِ ما حفظته قبل إعادة النظر'),
        ),
        const SizedBox(height: 12),
        const _Notice(
          text: 'هذا نموذج أولي. يجب اعتماد نص المصحف والرواية والتفسير والمفاتيح التعليمية من مختصين قبل الإطلاق الرسمي.',
        ),
      ],
    );
  }

  Widget _metric(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _pathTab() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: const [
        Text('مسار التعلّم', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        _Stage(number: '01', title: 'التعرّف والتثبيت', detail: 'قراءة واعية وتقسيم المقطع إلى وحدات قصيرة.'),
        _Stage(number: '02', title: 'التصوير الذهني المكتوب', detail: 'مفاتيح لفظية مترابطة، وليست تفسيرًا للآيات.'),
        _Stage(number: '03', title: 'الحفظ التراكمي', detail: 'استرجاع الجزء ثم وصله بما قبله.'),
        _Stage(number: '04', title: 'اختبار الإتقان', detail: 'تسميع ومراجعة الأخطاء وتحديد مواضع الضعف.'),
      ],
    );
  }

  Widget _reviewTab() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: const [
        Text('مركز المراجعة', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        _Stage(number: 'اليوم', title: 'مراجعة قريبة', detail: 'استرجاع المقطع بعد جلسة الحفظ.'),
        _Stage(number: 'غدًا', title: 'مراجعة تثبيت', detail: 'استدعاء من الذاكرة ثم التحقق من المصحف.'),
        _Stage(number: '7 أيام', title: 'مراجعة دورية', detail: 'اختبار الاستمرارية وربط المقاطع.'),
        _Notice(text: 'مواعيد المراجعة هنا توضيحية. ستصبح شخصية عند تطوير محرك التكرار المتباعد.'),
      ],
    );
  }

  Widget _progressTab() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('إنجازي', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        _Stage(number: '$_xp XP', title: 'النقاط المكتسبة', detail: 'تُضاف النقاط عند إكمال الجلسات.'),
        _Stage(number: '$_lessons', title: 'الدروس المكتملة', detail: 'عدد الجلسات التي أنهيتها.'),
        _Stage(number: '$_page', title: 'الصفحة المختارة', detail: 'آخر صفحة اخترتها للتدرب.'),
        const _Notice(
          text: 'لوحة الإحصاءات التفصيلية، ومؤشرات دقة الاسترجاع، ولوحة المعلم تحتاج خادمًا وقاعدة بيانات في مرحلة التطوير التالية.',
        ),
      ],
    );
  }

  Future<void> _choosePage() async {
    final controller = TextEditingController(text: '$_page');
    final value = await showDialog<int>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('اختيار صفحة المصحف'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'من 1 إلى 604'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              final page = int.tryParse(controller.text);
              if (page != null && page >= 1 && page <= 604) {
                Navigator.pop(dialogContext, page);
              }
            },
            child: const Text('متابعة'),
          ),
        ],
      ),
    );
    if (value == null) return;
    await _savePage(value);
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LessonPage(page: value, onComplete: _completeLesson),
      ),
    );
    if (mounted) setState(() {});
  }
}

class LessonPage extends StatefulWidget {
  final int page;
  final Future<void> Function() onComplete;

  const LessonPage({super.key, required this.page, required this.onComplete});

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  int step = 0;
  int answer = -1;
  bool completed = false;

  final titles = [
    'التعرّف على المقطع',
    'مفتاح التخيّل المكتوب',
    'الاسترجاع النشط',
    'تحدّي الإتقان',
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('جلسة الحفظ • صفحة ${widget.page}')),
        body: SafeArea(
          child: completed
              ? _success()
              : Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('المرحلة ${step + 1} من 4',
                          style: const TextStyle(color: purple, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(value: (step + 1) / 4, color: purple),
                      const SizedBox(height: 20),
                      Text(titles[step],
                          style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 14),
                      Expanded(child: _stepContent()),
                      FilledButton(
                        onPressed: step == 2 && answer != 1
                            ? null
                            : () async {
                                if (step < 3) {
                                  setState(() {
                                    step++;
                                    answer = -1;
                                  });
                                } else {
                                  await widget.onComplete();
                                  if (mounted) setState(() => completed = true);
                                }
                              },
                        child: Text(step == 3 ? 'إنهاء الجلسة +25 XP' : 'متابعة'),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    if (step == 0) {
      return const _Notice(
        text: 'ابدأ من المصحف المعتمد، واقرأ المقطع بتأنٍّ، وقسّمه إلى وحدات قصيرة. نص الصفحة سيُربط بقاعدة قرآنية موثوقة بعد تحديد طبعة المصحف والرواية ومراجعتهما.',
      );
    }
    if (step == 1) {
      return const SingleChildScrollView(
        child: Column(
          children: [
            _Notice(
              text: 'التصوير الذهني المكتوب: مفتاح لفظي موجز يذكّرك بتسلسل المعاني، فتستحضره أثناء التسميع. هو وسيلة تذكّر وليس تفسيرًا ولا بديلًا عن كتب التفسير المعتمدة.',
            ),
            SizedBox(height: 12),
            _Notice(
              text: 'طريقة الربط: ابدأ بمفتاح المقطع الأول، واجعل نهايته تذكّرك بالمقطع التالي. كرر السلسلة ذهنيًا ثم سمّع من حفظك.',
            ),
            SizedBox(height: 12),
            _Notice(
              text: 'ضابط شرعي: لا تُنشأ مشاهد للغيب أو للذات الإلهية، ولا تُضاف أحداث على أنها معنى للآية. تُراجع المفاتيح من مختصين قبل نشرها.',
            ),
          ],
        ),
      );
    }
    if (step == 2) {
      final options = [
        'إعادة القراءة بسرعة دون توقف',
        'إغلاق المصحف ومحاولة الاسترجاع ثم التحقق',
        'تجاوز المراجعة مباشرة',
      ];
      return ListView(
        children: [
          const Text(
            'ما أفضل خطوة بعد قراءة المقطع بتأنٍّ؟',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < options.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: answer == i ? pale : Colors.white,
                ),
                onPressed: () => setState(() => answer = i),
                child: Text(options[i]),
              ),
            ),
          if (answer != -1)
            Text(
              answer == 1
                  ? 'إجابة صحيحة، أحسنت!'
                  : 'حاول مرة أخرى؛ الاسترجاع النشط يساعد على تثبيت الحفظ.',
              style: TextStyle(
                color: answer == 1 ? Colors.green : Colors.deepOrange,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      );
    }
    return const _Notice(
      text: 'سمّع المقطع دون النظر إلى المصحف، ثم افتحه وصحّح بنفسك. سجّل مواضع التردد لتظهر في قائمة المراجعة. التسجيل الصوتي والتصحيح الآلي غير متاحين في هذا النموذج.',
    );
  }

  Widget _success() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.stars_rounded, color: Color(0xFFE2A83B), size: 80),
          const Text('أتممت جلسة التعلّم',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('+25 XP', style: TextStyle(color: purple, fontSize: 22)),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('العودة'),
          ),
        ],
      ),
    );
  }
}

class _Stage extends StatelessWidget {
  final String number;
  final String title;
  final String detail;

  const _Stage({required this.number, required this.title, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: pale,
          child: Text(number, style: const TextStyle(color: purple, fontSize: 11)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(detail),
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  final String text;

  const _Notice({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: pale,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(text, style: const TextStyle(height: 1.7)),
    );
  }
}
