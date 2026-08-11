import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const QuoteApp());
}

class QuoteApp extends StatefulWidget {
  const QuoteApp({super.key});

  @override
  State<QuoteApp> createState() => _QuoteAppState();
}

class _QuoteAppState extends State<QuoteApp> {
  // التحكم في وضع الثيم (فاتح / داكن)
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.dark) {
        _themeMode = ThemeMode.light;
      } else {
        _themeMode = ThemeMode.dark;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'اقتباس اليوم',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,

      // الوضع الفاتح (Light Mode)
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: const Color(0xFF2C3E50),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      ),

      // الوضع الليلي (Dark Mode)
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFF34495E),
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),

      home: QuoteHomeScreen(
        toggleTheme: _toggleTheme,
      ),
    );
  }
}

class QuoteHomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;

  const QuoteHomeScreen({
    super.key,
    required this.toggleTheme,
  });

  @override
  State<QuoteHomeScreen> createState() => _QuoteHomeScreenState();
}

class _QuoteHomeScreenState extends State<QuoteHomeScreen> {
  // قائمة تضم 31 اقتباساً تحفيزياً لكل يوم في الشهر
  final List<String> _quotes = const [
    "النجاح هو محصلة اجتهادات صغيرة تتكرر يوماً بعد يوم.",
    "لا تنتظر الفرصة، بل اصنعها بنفسك.",
    "رحلة الألف ميل تبدأ بصلابة الخطوة الأولى.",
    "سر التقدم هو البداية.",
    "الإيمان بالنفس هو الخطوة الأولى لنيل النجاح.",
    "لا تقاس العظمة بما تحققه، بل بالمصاعب التي تتغلب عليها.",
    "الشخص الذي لم يرتكب أخطاء لم يجرب أي شيء جديد.",
    "الانضباط هو الجسر بين الأهداف والإنجازات.",
    "كل يوم جديد هو فرصة جديدة لكتابة قصة أروع.",
    "لا تتوقف عندما تتعب، توقف عندما تنتهي.",
    "العقل المستوعب للفكرة الجديدة لا يعود أبدًا لأبعاده القديمة.",
    "المستقبل ينتمي للذين يؤمنون بجمال أحلامهم.",
    "التحديات هي ما يجعل الحياة مثيرة، والتغلب عليها هو ما يجعل للحياة معنى.",
    "الصبر والتفاؤل هما مفتاح كل باب مغلق.",
    "العمل الجماعي والاجتهاد الشخصي هما جناحا النجاح.",
    "إن لم تزد على الحياة شيئاً، فأنت زيادة عليها.",
    "أفضل وقت لغرس شجرة كان قبل عشرين سنة، وثاني أفضل وقت هو الآن.",
    "ليس الشجاع من لا يشعر بالخوف، بل من يتغلب عليه.",
    "الإنتاجية ليست في عمل المزيد، بل في الإنجاز الأهم.",
    "السر الحقيقي للسعادة هو أن تحب ما تفعل.",
    "ارسم هدفك بوضوح وانسج خطواتك بثبات.",
    "القوة لا تأتي من القدرة الجسدية، بل من إرادة لا تقهر.",
    "غير أفكارك وتتغير دنياك.",
    "العثرة ليست نهاية الطريق، بل بداية لتعلم الاتزان.",
    "حكمتك اليوم تخلق واقعك غداً.",
    "المستحيل مجرد كلمة في قاموس الضعفاء.",
    "العمل الدؤوب يتغلب على الموهبة عندما لا تعمل الموهبة بجد.",
    "ابتسم، فاليوم هو بداية بقية حياتك.",
    "قد تجد في كل حافة سقطة فرصة جديدة للنهوض.",
    "الطريق للقمة ليس مفروشاً بالورد، لكن منظر القمة يستحق كل جهد.",
    "اجعل شغفك محركك اليومي نحو التميز."
  ];

  late int _currentDay;

  @override
  void initState() {
    super.initState();
    _updateDay();
  }

  void _updateDay() {
    final now = DateTime.now();
    int day = now.day;
    if (day < 1) day = 1;
    if (day > 31) day = 31;
    setState(() {
      _currentDay = day;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final quoteIndex = (_currentDay - 1) % _quotes.length;
    final currentQuote = _quotes[quoteIndex];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'اقتباس اليوم',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          actions: [
            IconButton(
              icon: Icon(
                isDarkMode ? Icons.wb_sunny_rounded : Icons.nightlight_round,
                color: isDarkMode ? Colors.amber : Colors.indigo,
              ),
              tooltip: isDarkMode ? 'الوضع الفاتح' : 'الوضع الليلي',
              onPressed: widget.toggleTheme,
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),

                // شارة رقم اليوم في الشهر
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? Colors.white.withOpacity(0.08)
                        : Colors.indigo.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: isDarkMode
                          ? Colors.white.withOpacity(0.1)
                          : Colors.indigo.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_today_rounded,
                        size: 16,
                        color: isDarkMode ? Colors.indigoAccent : Colors.indigo,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'اليوم $_currentDay من الشهر',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color:
                              isDarkMode ? Colors.white70 : Colors.indigo[900],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // بطاقة عرض الاقتباس
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28.0),
                  decoration: BoxDecoration(
                    color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: isDarkMode
                            ? Colors.black.withOpacity(0.4)
                            : Colors.indigo.withOpacity(0.08),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    border: Border.all(
                      color: isDarkMode
                          ? Colors.white.withOpacity(0.08)
                          : Colors.grey.withOpacity(0.15),
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.format_quote_rounded,
                        size: 52,
                        color: isDarkMode ? Colors.indigoAccent : Colors.indigo,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        currentQuote,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          height: 1.7,
                          fontWeight: FontWeight.w700,
                          color: isDarkMode
                              ? Colors.white
                              : const Color(0xFF2D3748),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Divider(
                        color: isDarkMode
                            ? Colors.white.withOpacity(0.1)
                            : Colors.grey.withOpacity(0.2),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'يتغير الاقتباس تلقائياً كل يوم',
                        style: TextStyle(
                          fontSize: 13,
                          color:
                              isDarkMode ? Colors.grey[400] : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // زر نسخ الاقتباس
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: currentQuote));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle_rounded,
                                  color: Colors.white, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'تم نسخ الاقتباس بنجاح!',
                                style: TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          backgroundColor:
                              isDarkMode ? Colors.indigo : Colors.indigo[800],
                          duration: const Duration(seconds: 2),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.copy_rounded, size: 20),
                    label: const Text(
                      'نسخ الاقتباس',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isDarkMode ? Colors.indigoAccent : Colors.indigo,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
