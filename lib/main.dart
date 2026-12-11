import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

const Color kPrimary = Color(0xFF2563EB);
const Color kBackground = Color(0xFFF8FAFC);
const Color kInk = Color(0xFF172554);
const Color kMuted = Color(0xFF64748B);
const Color kLine = Color(0xFFE2E8F0);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DalilApp());
}

class DalilApp extends StatelessWidget {
  const DalilApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: kPrimary, primary: kPrimary, surface: Colors.white),
      scaffoldBackgroundColor: kBackground,
      textTheme: GoogleFonts.tajawalTextTheme(),
      appBarTheme: const AppBarTheme(backgroundColor: kBackground, foregroundColor: kInk, elevation: 0, centerTitle: false),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: kLine)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: kLine)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: kPrimary, width: 1.5)),
      ),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'دليل الأوامر الذكية',
      theme: base.copyWith(textTheme: GoogleFonts.tajawalTextTheme(base.textTheme)),
      locale: const Locale('ar'),
      home: const Directionality(textDirection: TextDirection.rtl, child: MainShell()),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;
  String _taskSeed = '';

  void _openBuilder([String seed = '']) {
    setState(() {
      _taskSeed = seed;
      _tab = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomePage(onBuild: _openBuilder),
      BuilderPage(initialTask: _taskSeed),
      LibraryPage(onUse: _openBuilder),
      const AboutPage(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Row(children: const [BrandMark(size: 38), SizedBox(width: 10), Text('دليل الأوامر الذكية', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19))]),
        actions: [IconButton(tooltip: 'حول التطبيق', onPressed: () => setState(() => _tab = 3), icon: const Icon(Icons.info_outline_rounded)), const SizedBox(width: 6)],
      ),
      body: IndexedStack(index: _tab, children: pages),
      bottomNavigationBar: NavigationBar(
        height: 72,
        selectedIndex: _tab,
        backgroundColor: Colors.white,
        indicatorColor: kPrimary.withOpacity(.12),
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome), label: 'منشئ الأوامر'),
          NavigationDestination(icon: Icon(Icons.library_books_outlined), selectedIcon: Icon(Icons.library_books), label: 'القوالب'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'حول التطبيق'),
        ],
      ),
    );
  }
}

class BrandMark extends StatelessWidget {
  final double size;
  const BrandMark({super.key, this.size = 54});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8), Color(0xFF172554)]),
        borderRadius: BorderRadius.circular(size * .28),
        boxShadow: [BoxShadow(color: kPrimary.withOpacity(.22), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.psychology_alt_rounded, color: Colors.white, size: size * .62),
          Positioned(top: size * .13, left: size * .15, child: Icon(Icons.auto_awesome, color: const Color(0xFFBFDBFE), size: size * .19)),
        ],
      ),
    );
  }
}

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color color;
  const AppCard({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kLine.withOpacity(.8)),
        boxShadow: [BoxShadow(color: const Color(0xFF0F172A).withOpacity(.035), blurRadius: 18, offset: const Offset(0, 6))],
      ),
      child: child,
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  const SectionTitle(this.title, {super.key, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: kInk)),
          if (subtitle != null) ...[const SizedBox(height: 3), Text(subtitle!, style: const TextStyle(color: kMuted, fontSize: 12))],
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final ValueChanged<String> onBuild;
  const HomePage({super.key, required this.onBuild});

  static const parts = [
    ('الدور', 'من الذي تريد من الذكاء الاصطناعي أن يكون؟', Icons.person_pin_rounded),
    ('السياق', 'ما المعلومات والخلفية التي يحتاجها؟', Icons.subject_rounded),
    ('المهمة', 'ما المطلوب تنفيذه بدقة؟', Icons.flag_rounded),
    ('المخرجات', 'كيف تريد شكل الإجابة النهائية؟', Icons.article_rounded),
    ('النبرة', 'ما الأسلوب المناسب للتواصل؟', Icons.record_voice_over_rounded),
  ];
  static const rules = [
    'ابدأ بفعل واضح ومحدد يصف النتيجة المطلوبة.',
    'قدّم سياقاً كافياً وحدّد الجمهور المستهدف.',
    'قسّم المهام الكبيرة إلى خطوات مرتبة.',
    'حدّد تنسيق الإجابة وطولها ومعايير جودتها.',
    'راجع النتيجة واطلب تحسينها عند الحاجة.',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF1D4ED8), Color(0xFF2563EB), Color(0xFF0F2D70)])),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.15), borderRadius: BorderRadius.circular(30)), child: const Text('مساحتك للإبداع والإنتاجية', style: TextStyle(color: Colors.white, fontSize: 11))),
              const SizedBox(height: 16),
              const Text('احترف هندسة الأوامر', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Text('حوّل أفكارك إلى تعليمات واضحة تساعد أدوات الذكاء الاصطناعي على تقديم نتائج أفضل.', style: TextStyle(color: Colors.white.withOpacity(.88), height: 1.6, fontSize: 14)),
              const SizedBox(height: 18),
              FilledButton.icon(onPressed: () => onBuild(''), style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: kPrimary), icon: const Icon(Icons.auto_awesome_rounded), label: const Text('أنشئ أمرك الآن', style: TextStyle(fontWeight: FontWeight.w800))),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const SectionTitle('المعادلة الذهبية للأمر', subtitle: 'اجمع العناصر الخمسة لتحصل على أمر واضح وقابل للتنفيذ.'),
        AppCard(
          child: Column(
            children: [
              for (int i = 0; i < parts.length; i++) ...[
                Row(
                  children: [
                    Container(width: 42, height: 42, decoration: BoxDecoration(color: kPrimary.withOpacity(.09), borderRadius: BorderRadius.circular(13)), child: Icon(parts[i].$3, color: kPrimary)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(parts[i].$1, style: const TextStyle(fontWeight: FontWeight.w800, color: kInk)), Text(parts[i].$2, style: const TextStyle(color: kMuted, fontSize: 12))])),
                    if (i < parts.length - 1) const Icon(Icons.add_rounded, color: kPrimary, size: 18),
                  ],
                ),
                if (i < parts.length - 1) const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Divider(height: 1, color: kLine)),
              ],
              const SizedBox(height: 10),
              Container(width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(13)), child: const Text('أمر ذكي = دور + سياق + مهمة + مخرجات + نبرة', textAlign: TextAlign.center, style: TextStyle(color: kPrimary, fontWeight: FontWeight.w900))),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const SectionTitle('القواعد الخمس للأمر الذهبي'),
        AppCard(child: Column(children: [for (int i = 0; i < rules.length; i++) Padding(padding: EdgeInsets.only(bottom: i == rules.length - 1 ? 0 : 13), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [CircleAvatar(radius: 13, backgroundColor: kPrimary.withOpacity(.1), child: Text('\${i + 1}', style: const TextStyle(color: kPrimary, fontSize: 12, fontWeight: FontWeight.bold))), const SizedBox(width: 10), Expanded(child: Text(rules[i], style: const TextStyle(height: 1.45, color: kInk)))]))])),
        const SizedBox(height: 18),
        const SectionTitle('ابدأ حسب المجال'),
        Wrap(spacing: 9, runSpacing: 9, children: [_quickChip('التسويق', Icons.campaign_rounded, onBuild), _quickChip('البرمجة', Icons.code_rounded, onBuild), _quickChip('الدراسة', Icons.school_rounded, onBuild), _quickChip('الأعمال', Icons.business_center_rounded, onBuild)]),
        const SizedBox(height: 22),
        const Center(child: Text('تم التصميم والتطوير بواسطة', style: TextStyle(color: kMuted, fontSize: 11))),
        const SizedBox(height: 3),
        const Center(child: Text('أحمد علي الأحرق', style: TextStyle(color: kInk, fontWeight: FontWeight.w900, fontSize: 14))),
      ],
    );
  }

  Widget _quickChip(String label, IconData icon, ValueChanged<String> onTap) {
    return ActionChip(onPressed: () => onTap('أريد إنشاء أمر احترافي في مجال $label.'), avatar: Icon(icon, size: 18, color: kPrimary), label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)), backgroundColor: Colors.white, side: const BorderSide(color: kLine), padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8));
  }
}

class BuilderPage extends StatefulWidget {
  final String initialTask;
  const BuilderPage({super.key, this.initialTask = ''});
  @override
  State<BuilderPage> createState() => _BuilderPageState();
}

class _BuilderPageState extends State<BuilderPage> {
  final _contextController = TextEditingController();
  final _taskController = TextEditingController();
  String _role = 'خبير متخصص';
  String _format = 'منظم بعناوين ونقاط';
  String _tone = 'احترافي وواضح';
  String? _result;
  final List<String> _roles = ['خبير متخصص', 'مستشار أعمال', 'مسوّق رقمي', 'مطور برمجيات', 'معلم ومدرب', 'باحث أكاديمي', 'كاتب محتوى', 'محلل بيانات'];
  final List<String> _formats = ['منظم بعناوين ونقاط', 'خطوات مرقمة', 'جدول مقارنة', 'تقرير مفصل', 'قائمة مختصرة', 'كود مع شرح'];
  final List<String> _tones = ['احترافي وواضح', 'ودود وبسيط', 'أكاديمي ورسمي', 'إبداعي وجذاب', 'مباشر ومختصر'];

  @override
  void initState() {
    super.initState();
    _taskController.text = widget.initialTask;
  }

  @override
  void didUpdateWidget(covariant BuilderPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialTask != oldWidget.initialTask && widget.initialTask.isNotEmpty) {
      _taskController.text = widget.initialTask;
      _result = null;
    }
  }

  @override
  void dispose() {
    _contextController.dispose();
    _taskController.dispose();
    super.dispose();
  }

  void _addTaskInstruction(String instruction) {
    final current = _taskController.text.trim();
    final updated = current.isEmpty ? instruction : '$current\\n$instruction';
    _taskController.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: updated.length),
    );
    setState(() {});
  }

  void _generate() {
    final task = _taskController.text.trim();
    if (task.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اكتب المهمة المطلوبة أولاً.')));
      return;
    }
    final contextText = _contextController.text.trim().isEmpty ? 'لا يوجد سياق إضافي؛ اطلب توضيح المعلومات الناقصة عند الحاجة.' : _contextController.text.trim();
    setState(() {
      _result = 'تصرّف بصفتك $_role.\\n\\nالسياق:\\n$contextText\\n\\nالمهمة المطلوبة:\\n$task\\n\\nصيغة المخرجات:\\n$_format\\n\\nالنبرة والأسلوب:\\n$_tone\\n\\nمعايير التنفيذ:\\n- قدّم إجابة دقيقة وعملية.\\n- نظّم الأفكار وتجنب التكرار والحشو.\\n- اذكر الافتراضات بوضوح، ولا تختلق معلومات.\\n- إذا كانت هناك معلومات أساسية ناقصة، فاطلب توضيحها قبل الافتراض.\\n- راجع الإجابة للتأكد من توافقها مع المطلوب.';
    });
  }

  Future<void> _copy() async {
    if (_result == null) return;
    await Clipboard.setData(ClipboardData(text: _result!));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم نسخ الأمر الاحترافي بنجاح.')));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        const SectionTitle('منشئ الأوامر الاحترافي', subtitle: 'املأ الحقول التالية، وسنرتبها لك في أمر واحد متكامل.'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _fieldLabel('1. اختر الدور'),
              DropdownButtonFormField<String>(value: _role, isExpanded: true, items: _roles.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => _role = v ?? _role)),
              const SizedBox(height: 16),
              _fieldLabel('2. اكتب السياق'),
              TextField(controller: _contextController, minLines: 3, maxLines: 5, decoration: const InputDecoration(hintText: 'اشرح الخلفية، الجمهور المستهدف، المجال، والقيود المهمة...')),
              const SizedBox(height: 16),
              _fieldLabel('3. حدّد المهمة'),
              TextField(controller: _taskController, minLines: 3, maxLines: 5, decoration: const InputDecoration(hintText: 'مثال: أعد خطة تسويقية لمتجر إلكتروني لمدة شهر...')),
              const SizedBox(height: 9),
              const Text('أدوات تعزيز المهمة', style: TextStyle(color: kMuted, fontSize: 12, fontWeight: FontWeight.w800)),
              const SizedBox(height: 7),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  ActionChip(
                    avatar: const Icon(Icons.checklist_rounded, size: 17, color: kPrimary),
                    label: const Text('خطوات تنفيذية'),
                    onPressed: () => _addTaskInstruction('قسّم التنفيذ إلى خطوات عملية مرتبة، وحدّد ناتجاً واضحاً لكل خطوة.'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.compare_arrows_rounded, size: 17, color: kPrimary),
                    label: const Text('قارن البدائل'),
                    onPressed: () => _addTaskInstruction('اقترح ثلاثة بدائل مناسبة، وقارن مزايا وعيوب كل بديل، ثم برّر التوصية الأفضل.'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.verified_rounded, size: 17, color: kPrimary),
                    label: const Text('معايير الجودة'),
                    onPressed: () => _addTaskInstruction('ضع معايير واضحة لقياس جودة النتيجة، وتحقق من الدقة والاكتمال وقابلية التطبيق قبل تقديمها.'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.help_outline_rounded, size: 17, color: kPrimary),
                    label: const Text('اسأل عن النواقص'),
                    onPressed: () => _addTaskInstruction('إذا كانت هناك معلومات أساسية ناقصة، فاسألني عنها أولاً ولا تفترض تفاصيل غير مؤكدة.'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.warning_amber_rounded, size: 17, color: kPrimary),
                    label: const Text('حلّل المخاطر'),
                    onPressed: () => _addTaskInstruction('حلّل المخاطر المحتملة، وقدّر أثرها واحتمال حدوثها، واقترح إجراءات عملية للوقاية والتعامل معها.'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.calendar_month_rounded, size: 17, color: kPrimary),
                    label: const Text('جدول زمني'),
                    onPressed: () => _addTaskInstruction('أنشئ جدولاً زمنياً واقعياً بمراحل ومواعيد ومدد تقديرية ونقاط مراجعة واضحة.'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.lightbulb_outline_rounded, size: 17, color: kPrimary),
                    label: const Text('أمثلة تطبيقية'),
                    onPressed: () => _addTaskInstruction('أرفق أمثلة تطبيقية واقعية ومتدرجة، واشرح كيف أطبق كل مثال خطوة بخطوة.'),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.summarize_rounded, size: 17, color: kPrimary),
                    label: const Text('ملخص تنفيذي'),
                    onPressed: () => _addTaskInstruction('ابدأ بملخص تنفيذي موجز يوضح الهدف والنتائج والتوصيات وأهم الخطوات التالية.'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _fieldLabel('4. صيغة المخرجات'),
              DropdownButtonFormField<String>(value: _format, isExpanded: true, items: _formats.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => _format = v ?? _format)),
              const SizedBox(height: 16),
              _fieldLabel('5. النبرة والأسلوب'),
              DropdownButtonFormField<String>(value: _tone, isExpanded: true, items: _tones.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => _tone = v ?? _tone)),
              const SizedBox(height: 20),
              SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: _generate, icon: const Icon(Icons.auto_awesome_rounded), label: const Padding(padding: EdgeInsets.symmetric(vertical: 13), child: Text('توليد الأمر الاحترافي', style: TextStyle(fontWeight: FontWeight.w800))))),
            ],
          ),
        ),
        if (_result != null) ...[
          const SizedBox(height: 18),
          const SectionTitle('الأمر الناتج'),
          AppCard(
            color: const Color(0xFFEFF6FF),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: const [Icon(Icons.check_circle_rounded, color: Color(0xFF16A34A)), SizedBox(width: 8), Text('أمرك جاهز للاستخدام', style: TextStyle(fontWeight: FontWeight.w900, color: kInk))]),
              const SizedBox(height: 12),
              SelectableText(_result!, style: const TextStyle(height: 1.65, color: kInk)),
              const SizedBox(height: 14),
              SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: _copy, icon: const Icon(Icons.copy_rounded), label: const Text('نسخ الأمر'))),
            ]),
          ),
        ],
      ],
    );
  }

  Widget _fieldLabel(String value) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(value, style: const TextStyle(fontWeight: FontWeight.w800, color: kInk)));
}

class PromptTemplate {
  final String title;
  final String category;
  final String description;
  final String prompt;
  final IconData icon;
  const PromptTemplate(this.title, this.category, this.description, this.prompt, this.icon);
}

const List<PromptTemplate> promptTemplates = [
  PromptTemplate('خطة تسويقية شهرية', 'التسويق', 'خطة محتوى وحملات قابلة للقياس.', 'تصرّف كخبير تسويق رقمي. أعد خطة تسويقية لمدة 30 يوماً لعلامة تجارية في مجال [المجال] تستهدف [الجمهور]. حدّد أهدافاً قابلة للقياس، وأفكار محتوى يومية، والقنوات المناسبة، والميزانية المقترحة، ومؤشرات الأداء. اعرض النتيجة في جدول أسبوعي واضح.', Icons.campaign_rounded),
  PromptTemplate('كتابة إعلان جذاب', 'التسويق', 'نص إعلاني يبرز القيمة ويحفّز الإجراء.', 'تصرّف ككاتب إعلانات محترف. اكتب 3 نسخ إعلانية لمنتج [اسم المنتج] تستهدف [الجمهور]. ابدأ بخطاف قوي، وضّح الفائدة، عالج اعتراضاً شائعاً، واختم بدعوة واضحة لاتخاذ إجراء. اجعل لكل نسخة زاوية إقناع مختلفة.', Icons.ads_click_rounded),
  PromptTemplate('تحليل الجمهور المستهدف', 'التسويق', 'قسّم الجمهور إلى شرائح عملية.', 'حلّل الجمهور المستهدف لمنتج [المنتج] في سوق [السوق]. أنشئ 3 شخصيات للعملاء تشمل الاحتياجات والدوافع والمخاوف والسلوك الشرائي والرسائل التسويقية المناسبة لكل شخصية. اعرض النتائج في جدول.', Icons.groups_rounded),
  PromptTemplate('تحسين محركات البحث', 'التسويق', 'خطة SEO عملية لموقعك.', 'تصرّف كخبير SEO. اقترح استراتيجية لتحسين ظهور موقع [نوع الموقع] في نتائج البحث حول موضوع [الموضوع]. حدّد نية البحث والكلمات المفتاحية، وهيكل المقال، والعناوين، والروابط الداخلية، والتحسينات التقنية ذات الأولوية.', Icons.search_rounded),
  PromptTemplate('مراجعة كود برمجي', 'البرمجة', 'اكتشاف الأخطاء وتحسين الجودة.', 'تصرّف كمراجع شيفرات خبير في [لغة البرمجة]. راجع الكود التالي: [ألصق الكود]. حدّد الأخطاء والمخاطر ومشكلات الأداء والأمان، ثم اقترح نسخة محسّنة. اشرح سبب كل تعديل، ولا تغيّر السلوك المطلوب دون توضيح.', Icons.code_rounded),
  PromptTemplate('بناء تطبيق Flutter', 'البرمجة', 'حوّل الفكرة إلى خطة تنفيذ تقنية.', 'تصرّف كمهندس Flutter خبير. صمّم بنية تطبيق لفكرة [وصف التطبيق]. اقترح تنظيم المجلدات وإدارة الحالة والنماذج والخدمات والتخزين ومعالجة الأخطاء والاختبارات. قدّم خطة تنفيذ مرحلية مع أمثلة كود قابلة للتوسعة.', Icons.phone_android_rounded),
  PromptTemplate('تصميم قاعدة بيانات', 'البرمجة', 'نمذجة الجداول والعلاقات والفهارس.', 'تصرّف كمهندس قواعد بيانات. صمّم مخطط قاعدة بيانات لنظام [وصف النظام]. حدّد الجداول والحقول وأنواع البيانات والمفاتيح والعلاقات والقيود والفهارس. اشرح قرارات التصميم وقدّم SQL لإنشاء الجداول.', Icons.storage_rounded),
  PromptTemplate('شرح خطأ برمجي', 'البرمجة', 'تشخيص السبب والحل خطوة بخطوة.', 'حلّل رسالة الخطأ التالية في [التقنية]: [رسالة الخطأ]. اشرح معنى الخطأ والسبب الأكثر احتمالاً، واطلب المعلومات الناقصة عند الحاجة، ثم قدّم خطوات تشخيص وحلاً عملياً مع مثال مصحح.', Icons.bug_report_rounded),
  PromptTemplate('شرح درس مبسط', 'الدراسة', 'افهم المفهوم بأمثلة متدرجة.', 'تصرّف كمعلم متمكن. اشرح موضوع [اسم الموضوع] لطالب في مستوى [المستوى] بلغة عربية واضحة. ابدأ بالفكرة الأساسية، ثم مثال بسيط، ثم تطبيق عملي، ثم ملخص لأهم النقاط، واختبر الفهم بثلاثة أسئلة مع الإجابات.', Icons.school_rounded),
  PromptTemplate('خطة مذاكرة', 'الدراسة', 'جدول مراجعة يناسب وقتك.', 'أنشئ خطة مذاكرة لمدة [المدة] لمواد [المواد]، مع مراعاة أن وقتي اليومي [عدد الساعات]. وزّع الدروس والمراجعة والاختبارات القصيرة، وضع فترات راحة وأيام تعويض. اعرض الجدول حسب الأيام والأولويات.', Icons.event_note_rounded),
  PromptTemplate('تلخيص كتاب أو مقال', 'الدراسة', 'استخراج الأفكار دون فقد المعنى.', 'لخّص النص التالي: [ألصق النص]. استخرج الفكرة الرئيسية، والأفكار الفرعية، والمصطلحات المهمة، والاستنتاجات. افصل بين ما ذكره النص وما تستنتجه أنت، ولا تضف معلومات غير موجودة.', Icons.menu_book_rounded),
  PromptTemplate('إعداد عرض تقديمي', 'الأعمال', 'هيكل شرائح واضح ومقنع.', 'أنشئ مخطط عرض تقديمي عن [الموضوع] موجّه إلى [الجمهور] ويتكون من [عدد] شرائح. لكل شريحة اكتب عنواناً ورسالة رئيسية ونقاطاً مختصرة واقتراحاً بصرياً. أضف افتتاحية قوية وخاتمة تتضمن الخطوة التالية.', Icons.present_to_all_rounded),
  PromptTemplate('خطة مشروع', 'الأعمال', 'أهداف ومراحل ومخاطر ومؤشرات.', 'تصرّف كمدير مشاريع. أعد خطة لتنفيذ مشروع [الوصف] خلال [المدة] وبموارد [الموارد]. حدّد النطاق والأهداف والمراحل والمهام والمسؤوليات والمخاطر والاعتماديات ومؤشرات النجاح. اعرضها في جدول زمني واضح.', Icons.assignment_turned_in_rounded),
  PromptTemplate('دراسة جدوى أولية', 'الأعمال', 'اختبر الفكرة قبل الاستثمار.', 'أعد دراسة جدوى أولية لمشروع [الفكرة] في [الموقع/السوق]. حلّل العملاء والمنافسين والقيمة المقترحة والتكاليف ومصادر الإيرادات والمخاطر. اذكر الافتراضات بوضوح، وقدّم سيناريو متحفظاً ومتوسطاً ومتفائلاً دون اختلاق بيانات سوقية.', Icons.analytics_rounded),
  PromptTemplate('كتابة بريد رسمي', 'الأعمال', 'رسالة مهنية واضحة ومختصرة.', 'اكتب بريداً إلكترونياً رسمياً باللغة العربية إلى [المستلم] بخصوص [الموضوع]. اجعل العنوان واضحاً، والافتتاحية مهذبة، والطلب محدداً، والنبرة احترافية ومختصرة. اختم بالشكر وبيانات المرسل كحقول قابلة للتعبئة.', Icons.mail_outline_rounded),
];

class LibraryPage extends StatefulWidget {
  final ValueChanged<String> onUse;
  const LibraryPage({super.key, required this.onUse});
  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  bool _showLibrary = false;
  String _query = '';
  String _category = 'الكل';
  final List<String> _categories = ['الكل', 'التسويق', 'البرمجة', 'الدراسة', 'الأعمال'];

  Future<void> _copy(String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم نسخ القالب إلى الحافظة.')));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = promptTemplates.where((t) {
      final matchesQuery = t.title.contains(_query) || t.description.contains(_query) || t.prompt.contains(_query);
      final matchesCategory = _category == 'الكل' || t.category == _category;
      return matchesQuery && matchesCategory;
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        const SectionTitle('القوالب والمقارنات', subtitle: 'تعلّم الفرق بين الأمر العام والأمر المصمم بعناية.'),
        AppCard(padding: const EdgeInsets.all(6), child: Row(children: [Expanded(child: _switchButton('المقارنة', !_showLibrary, () => setState(() => _showLibrary = false))), Expanded(child: _switchButton('مكتبة القوالب', _showLibrary, () => setState(() => _showLibrary = true)))])),
        const SizedBox(height: 14),
        if (!_showLibrary) _comparisonView() else ...[
          TextField(onChanged: (v) => setState(() => _query = v.trim()), decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded), hintText: 'ابحث عن قالب أو مجال...')),
          const SizedBox(height: 12),
          SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: _categories.map((c) => Padding(padding: const EdgeInsets.only(left: 7), child: ChoiceChip(label: Text(c), selected: _category == c, onSelected: (_) => setState(() => _category = c), selectedColor: kPrimary.withOpacity(.13), labelStyle: TextStyle(color: _category == c ? kPrimary : kMuted, fontWeight: FontWeight.w700)))).toList())),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('القوالب الجاهزة', style: TextStyle(fontWeight: FontWeight.w900, color: kInk, fontSize: 16)), Text('\${filtered.length} قالب', style: const TextStyle(color: kMuted, fontSize: 12))]),
          const SizedBox(height: 10),
          if (filtered.isEmpty) const AppCard(child: Center(child: Text('لا توجد قوالب مطابقة لبحثك.'))) else ...filtered.map(_templateCard),
        ],
      ],
    );
  }

  Widget _switchButton(String label, bool selected, VoidCallback onTap) {
    return TextButton(onPressed: onTap, style: TextButton.styleFrom(backgroundColor: selected ? kPrimary : Colors.transparent, foregroundColor: selected ? Colors.white : kMuted, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), padding: const EdgeInsets.symmetric(vertical: 13)), child: Text(label, style: const TextStyle(fontWeight: FontWeight.w800)));
  }

  Widget _comparisonView() {
    const weak = 'اكتب لي خطة تسويق لمشروعي.';
    const strong = 'تصرّف كخبير تسويق للمشروعات الصغيرة. أعد خطة تسويقية لمدة 30 يوماً لمتجر يبيع [نوع المنتجات] ويستهدف [الجمهور] في [المدينة]. اقترح أهدافاً قابلة للقياس، وأفكار محتوى أسبوعية، وقنوات مناسبة، وميزانية تقديرية، ومؤشرات أداء. اعرض الخطة في جدول عملي، واذكر الافتراضات التي تحتاج إلى تأكيد.';
    return Column(children: [
      AppCard(color: const Color(0xFFFFF7F7), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(children: [Icon(Icons.close_rounded, color: Color(0xFFDC2626)), SizedBox(width: 8), Text('أمر ضعيف', style: TextStyle(color: Color(0xFFB91C1C), fontWeight: FontWeight.w900))]),
        const SizedBox(height: 10), const Text(weak, style: TextStyle(height: 1.6, color: kInk)),
        const SizedBox(height: 10), const Text('المشكلة: عام جداً، بلا سياق أو جمهور أو مدة أو شكل واضح للنتيجة.', style: TextStyle(color: kMuted, fontSize: 12)),
        Align(alignment: AlignmentDirectional.centerEnd, child: TextButton.icon(onPressed: () => widget.onUse(weak), icon: const Icon(Icons.edit_outlined), label: const Text('تعديل واستخدام'))),
      ])),
      const SizedBox(height: 12),
      AppCard(color: const Color(0xFFF0FDF4), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(children: [Icon(Icons.check_circle_rounded, color: Color(0xFF16A34A)), SizedBox(width: 8), Text('أمر احترافي', style: TextStyle(color: Color(0xFF15803D), fontWeight: FontWeight.w900))]),
        const SizedBox(height: 10), const SelectableText(strong, style: TextStyle(height: 1.6, color: kInk)),
        const SizedBox(height: 10), const Text('لماذا هو أفضل؟ يحدد الدور والسياق والمهمة والمخرجات ومعايير النجاح.', style: TextStyle(color: kMuted, fontSize: 12)),
        Align(alignment: AlignmentDirectional.centerEnd, child: TextButton.icon(onPressed: () => widget.onUse(strong), icon: const Icon(Icons.rocket_launch_rounded), label: const Text('تعديل واستخدام'))),
        Align(alignment: AlignmentDirectional.centerEnd, child: TextButton.icon(onPressed: () => _copy(strong), icon: const Icon(Icons.copy_rounded), label: const Text('نسخ الأمر'))),
      ])),
    ]);
  }

  Widget _templateCard(PromptTemplate item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: kPrimary.withOpacity(.09), borderRadius: BorderRadius.circular(13)), child: Icon(item.icon, color: kPrimary)),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item.title, style: const TextStyle(fontWeight: FontWeight.w900, color: kInk)), Text('\${item.category} • \${item.description}', style: const TextStyle(color: kMuted, fontSize: 11))])),
        ]),
        const SizedBox(height: 12),
        Text(item.prompt, maxLines: 4, overflow: TextOverflow.ellipsis, style: const TextStyle(color: kInk, height: 1.5, fontSize: 12)),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.end, children: [
          TextButton.icon(onPressed: () => _copy(item.prompt), icon: const Icon(Icons.copy_rounded, size: 18), label: const Text('نسخ')),
          const SizedBox(width: 6),
          FilledButton.tonalIcon(onPressed: () => widget.onUse(item.prompt), icon: const Icon(Icons.edit_rounded, size: 18), label: const Text('استخدم القالب')),
        ]),
      ])),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        AppCard(padding: const EdgeInsets.all(22), child: Column(children: [
          const BrandMark(size: 86),
          const SizedBox(height: 15),
          const Text('دليل الأوامر الذكية', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: kInk)),
          const SizedBox(height: 7),
          const Text('رفيقك لصناعة أوامر دقيقة واحترافية', textAlign: TextAlign.center, style: TextStyle(color: kMuted)),
          const SizedBox(height: 15),
          Container(padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7), decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(30)), child: const Text('الإصدار 1.0.0', style: TextStyle(color: kPrimary, fontWeight: FontWeight.w800))),
        ])),
        const SizedBox(height: 16),
        const SectionTitle('عن التطبيق'),
        const AppCard(child: Text('دليل الأوامر الذكية هو تطبيق عربي يساعدك على فهم هندسة الأوامر وكتابة تعليمات أكثر وضوحاً لأدوات الذكاء الاصطناعي. يضم التطبيق معادلة مبسطة لبناء الأمر، ومنشئاً تفاعلياً، ومقارنة تعليمية، ومكتبة من 15 قالباً جاهزاً في مجالات التسويق والبرمجة والدراسة والأعمال.', style: TextStyle(color: kInk, height: 1.8))),
        const SizedBox(height: 16),
        const SectionTitle('ماذا يقدم لك؟'),
        const AppCard(child: Column(children: [
          _FeatureRow(icon: Icons.auto_awesome, title: 'منشئ أوامر تفاعلي', detail: 'اجمع عناصر الأمر في صياغة واحدة.'),
          Divider(height: 22, color: kLine),
          _FeatureRow(icon: Icons.library_books_rounded, title: 'مكتبة قوالب', detail: '15 قالباً قابلاً للبحث والنسخ والتعديل.'),
          Divider(height: 22, color: kLine),
          _FeatureRow(icon: Icons.compare_arrows_rounded, title: 'تعلم بالمقارنة', detail: 'اكتشف كيف تحسّن جودة الأمر.'),
          Divider(height: 22, color: kLine),
          _FeatureRow(icon: Icons.language_rounded, title: 'تجربة عربية', detail: 'واجهة عربية كاملة باتجاه RTL.'),
        ])),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), gradient: const LinearGradient(colors: [Color(0xFF1D4ED8), Color(0xFF172554)])),
          child: Column(children: [
            const Icon(Icons.workspace_premium_rounded, color: Color(0xFFBFDBFE), size: 34),
            const SizedBox(height: 10),
            const Text('حقوق التطوير', style: TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 7),
            const Text('تم التصميم والتطوير بواسطة:', style: TextStyle(color: Colors.white, fontSize: 14)),
            const SizedBox(height: 5),
            const Text('أحمد علي الأحرق', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 23)),
            const SizedBox(height: 8),
            Text('جميع الحقوق محفوظة © 2026', style: TextStyle(color: Colors.white.withOpacity(.72), fontSize: 11)),
          ]),
        ),
      ],
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;
  const _FeatureRow({required this.icon, required this.title, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(width: 40, height: 40, decoration: BoxDecoration(color: kPrimary.withOpacity(.09), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: kPrimary)),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: kInk)), Text(detail, style: const TextStyle(color: kMuted, fontSize: 11))])),
    ]);
  }
}
