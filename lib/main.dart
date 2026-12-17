import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() => runApp(const PictoSpellApp());

class PictoSpellApp extends StatelessWidget {
  const PictoSpellApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PictoSpell',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      home: const GameScreen(),
    );
  }
}

class WordItem {
  final String en;
  final String category;
  final String difficulty;
  final String emoji;
  final Color cardColor;
  final Map<String, String> translations;

  const WordItem({
    required this.en,
    required this.category,
    required this.difficulty,
    required this.emoji,
    required this.cardColor,
    required this.translations,
  });
}

const List<WordItem> wordDatabase = [
  WordItem(en: 'BED', category: 'home', difficulty: 'easy', emoji: '🛏️', cardColor: Color(0xFF3B82F6), translations: {'en': 'Furniture for sleeping', 'fa': 'تخت خواب', 'ar': 'سرير', 'es': 'Cama', 'tr': 'Yatak'}),
  WordItem(en: 'CUP', category: 'home', difficulty: 'easy', emoji: '☕', cardColor: Color(0xFFEC4899), translations: {'en': 'Container for drinking', 'fa': 'فنجان', 'ar': 'كوب', 'es': 'Taza', 'tr': 'Fincan'}),
  WordItem(en: 'LAMP', category: 'home', difficulty: 'easy', emoji: '🛋️', cardColor: Color(0xFFF59E0B), translations: {'en': 'Living room comfort', 'fa': 'مبل / چراغ', 'ar': 'أريكة', 'es': 'Sofá', 'tr': 'Koltuk'}),
  WordItem(en: 'CHAIR', category: 'home', difficulty: 'normal', emoji: '🪑', cardColor: Color(0xFF8B5CF6), translations: {'en': 'Seat for one person', 'fa': 'صندلی', 'ar': 'كرسي', 'es': 'Silla', 'tr': 'Sandalye'}),
  WordItem(en: 'MIRROR', category: 'home', difficulty: 'normal', emoji: '🪞', cardColor: Color(0xFF06B6D4), translations: {'en': 'Reflects your image', 'fa': 'آینه', 'ar': 'مرآة', 'es': 'Espejo', 'tr': 'Ayna'}),
  WordItem(en: 'CURTAIN', category: 'home', difficulty: 'hard', emoji: '🪟', cardColor: Color(0xFF10B981), translations: {'en': 'Window cover', 'fa': 'پنجره / پرده', 'ar': 'نافذة', 'es': 'Ventana', 'tr': 'Pencere'}),
  WordItem(en: 'CAT', category: 'animals', difficulty: 'easy', emoji: '🐱', cardColor: Color(0xFFF97316), translations: {'en': 'Small furry pet', 'fa': 'گربه', 'ar': 'قطة', 'es': 'Gato', 'tr': 'Kedi'}),
  WordItem(en: 'DOG', category: 'animals', difficulty: 'easy', emoji: '🐶', cardColor: Color(0xFF3B82F6), translations: {'en': 'Loyal barking pet', 'fa': 'سگ', 'ar': 'كلب', 'es': 'Perro', 'tr': 'Köpek'}),
  WordItem(en: 'BIRD', category: 'animals', difficulty: 'easy', emoji: '🦜', cardColor: Color(0xFF10B981), translations: {'en': 'Colorful flying bird', 'fa': 'پرنده', 'ar': 'طائر', 'es': 'Pájaro', 'tr': 'Kuş'}),
  WordItem(en: 'RABBIT', category: 'animals', difficulty: 'normal', emoji: '🐰', cardColor: Color(0xFFEC4899), translations: {'en': 'Animal with long ears', 'fa': 'خرگوش', 'ar': 'أرنب', 'es': 'Conejo', 'tr': 'Tavşan'}),
  WordItem(en: 'ELEPHANT', category: 'animals', difficulty: 'hard', emoji: '🐘', cardColor: Color(0xFF6366F1), translations: {'en': 'Huge grey animal', 'fa': 'فیل', 'ar': 'فيل', 'es': 'Elefante', 'tr': 'Fil'}),
  WordItem(en: 'EYE', category: 'body', difficulty: 'easy', emoji: '👁️', cardColor: Color(0xFF0EA5E9), translations: {'en': 'Organ for seeing', 'fa': 'چشم', 'ar': 'عين', 'es': 'Ojo', 'tr': 'Göz'}),
  WordItem(en: 'HAND', category: 'body', difficulty: 'easy', emoji: '✋', cardColor: Color(0xFFF59E0B), translations: {'en': 'End of arm with fingers', 'fa': 'دست', 'ar': 'يد', 'es': 'Mano', 'tr': 'El'}),
  WordItem(en: 'HEART', category: 'body', difficulty: 'normal', emoji: '❤️', cardColor: Color(0xFFEF4444), translations: {'en': 'Organ pumping blood', 'fa': 'قلب', 'ar': 'قلب', 'es': 'Corazón', 'tr': 'Kalp'}),
  WordItem(en: 'SHOULDER', category: 'body', difficulty: 'hard', emoji: '💪', cardColor: Color(0xFF8B5CF6), translations: {'en': 'Arm and shoulder', 'fa': 'شانه و بازو', 'ar': 'كتف', 'es': 'Hombro', 'tr': 'Omuz'}),
  WordItem(en: 'KEY', category: 'everyday', difficulty: 'easy', emoji: '🔑', cardColor: Color(0xFFEAB308), translations: {'en': 'Opens a lock', 'fa': 'کلید', 'ar': 'مفتاح', 'es': 'Llave', 'tr': 'Anahtar'}),
  WordItem(en: 'WATCH', category: 'everyday', difficulty: 'normal', emoji: '⌚', cardColor: Color(0xFF14B8A6), translations: {'en': 'Worn on the wrist', 'fa': 'ساعت مچی', 'ar': 'ساعة يد', 'es': 'Reloj', 'tr': 'Kol saati'}),
  WordItem(en: 'CAMERA', category: 'everyday', difficulty: 'normal', emoji: '📷', cardColor: Color(0xFF6366F1), translations: {'en': 'Takes photographs', 'fa': 'دوربین', 'ar': 'كاميرا', 'es': 'Cámara', 'tr': 'Kamera'}),
  WordItem(en: 'UMBRELLA', category: 'everyday', difficulty: 'hard', emoji: '☂️', cardColor: Color(0xFFEC4899), translations: {'en': 'Protects from rain', 'fa': 'چتر', 'ar': 'مظلة', 'es': 'Paraguas', 'tr': 'Şemsiye'}),
];
const Map<String, Map<String, String>> uiStrings = {
  'en': {'title': 'PictoSpell', 'next': 'Next Word', 'hint1': '1 Letter (15)', 'hintFull': 'Full Word (50)', 'modeImg': 'Image Mode', 'modeWord': 'Word Mode', 'all': 'All Categories', 'home': 'Home Items', 'animals': 'Animals', 'body': 'Body Parts', 'everyday': 'Everyday', 'easy': 'Easy (100)', 'normal': 'Normal (200)', 'hard': 'Hard (300)', 'daily': 'Daily Bonus', 'challenge': '60s Challenge', 'vocab': 'My Vocab', 'shop': 'Coin Shop', 'freeAd': 'Watch Ad (+50 Coins)', 'buy': 'Google Play Pay', 'stage': 'Stage', 'doubleAd': 'Watch Ad (2x Coins)', 'claim': 'Claim +50'},
  'fa': {'title': 'پیکتواسپل', 'next': 'کلمه بعدی', 'hint1': 'یک حرف (۱۵)', 'hintFull': 'کل کلمه (۵۰)', 'modeImg': 'حالت تصویر', 'modeWord': 'حالت کلمه', 'all': 'همه دسته‌ها', 'home': 'وسایل خانه', 'animals': 'حیوانات', 'body': 'اعضای بدن', 'everyday': 'وسایل روزمره', 'easy': 'آسان (۱۰۰)', 'normal': 'متوسط (۲۰۰)', 'hard': 'سخت (۳۰۰)', 'daily': 'جایزه روزانه', 'challenge': 'چالش ۶۰ ثانیه', 'vocab': 'لغات من', 'shop': 'فروشگاه سکه', 'freeAd': 'تبلیغ رایگان (+۵۰ سکه)', 'buy': 'پرداخت گوگل‌پلی', 'stage': 'مرحله', 'doubleAd': 'تبلیغ (۲ برابر سکه)', 'claim': 'دریافت +۵۰'},
  'ar': {'title': 'بيكتوسبيل', 'next': 'الكلمة التالية', 'hint1': 'حرف (15)', 'hintFull': 'كاملة (50)', 'modeImg': 'صورة', 'modeWord': 'كلمة', 'all': 'الكل', 'home': 'المنزل', 'animals': 'الحيوانات', 'body': 'الجسم', 'everyday': 'يومية', 'easy': 'سهل (100)', 'normal': 'متوسط (200)', 'hard': 'صعب (300)', 'daily': 'مكافأة يومية', 'challenge': 'تحدي 60 ثانية', 'vocab': 'مفرداتي', 'shop': 'متجر العملات', 'freeAd': 'إعلان مجاني (+50)', 'buy': 'دفع جوجل بلاي', 'stage': 'مرحلة', 'doubleAd': 'إعلان (مضاعفة)', 'claim': 'استلام +50'},
  'es': {'title': 'PictoSpell', 'next': 'Siguiente', 'hint1': '1 Letra (15)', 'hintFull': 'Completa (50)', 'modeImg': 'Imagen', 'modeWord': 'Palabra', 'all': 'Todas', 'home': 'Hogar', 'animals': 'Animales', 'body': 'Cuerpo', 'everyday': 'Diario', 'easy': 'Fácil (100)', 'normal': 'Normal (200)', 'hard': 'Difícil (300)', 'daily': 'Bono Diario', 'challenge': 'Reto 60s', 'vocab': 'Mi Vocabulario', 'shop': 'Tienda', 'freeAd': 'Ver Anuncio (+50)', 'buy': 'Pago Google Play', 'stage': 'Nivel', 'doubleAd': 'Anuncio (2x)', 'claim': 'Reclamar +50'},
  'tr': {'title': 'PictoSpell', 'next': 'Sonraki', 'hint1': '1 Harf (15)', 'hintFull': 'Tamamı (50)', 'modeImg': 'Resim', 'modeWord': 'Kelime', 'all': 'Tümü', 'home': 'Ev Eşyaları', 'animals': 'Hayvanlar', 'body': 'Vücut', 'everyday': 'Günlük', 'easy': 'Kolay (100)', 'normal': 'Orta (200)', 'hard': 'Zor (300)', 'daily': 'Günlük Ödül', 'challenge': '60sn Meydan', 'vocab': 'Kelimelerim', 'shop': 'Mağaza', 'freeAd': 'Reklam İzle (+50)', 'buy': 'Google Play Öde', 'stage': 'Aşama', 'doubleAd': 'Reklam (2x)', 'claim': 'Al +50'},
};

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final FlutterTts _tts = FlutterTts();
  String lang = 'fa';
  String selectedCategory = 'all';
  String selectedDifficulty = 'easy';
  bool isImageMode = true;
  int coins = 120;
  int currentIndex = 0;

  List<String?> answerSlots = [];
  List<Map<String, dynamic>> bankLetters = [];
  bool isSolved = false;
  List<WordItem> learnedWords = [];

  bool isChallengeActive = false;
  int timeLeft = 60;
  int challengeScore = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadWord();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _initTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
  }

  Future<void> _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  int get maxStages => selectedDifficulty == 'easy' ? 100 : (selectedDifficulty == 'normal' ? 200 : 300);

  List<WordItem> get filteredWords {
    final list = wordDatabase.where((w) {
      final catOk = selectedCategory == 'all' || w.category == selectedCategory;
      final diffOk = w.difficulty == selectedDifficulty;
      return catOk && diffOk;
    }).toList();
    return list.isEmpty ? wordDatabase : list;
  }

  WordItem get currentWord => filteredWords[currentIndex % filteredWords.length];
  void _loadWord() {
    final word = currentWord.en;
    answerSlots = List<String?>.filled(word.length, null);
    isSolved = false;

    final chars = word.split('');
    int decoyCount = selectedDifficulty == 'easy' ? 0 : (selectedDifficulty == 'normal' ? 4 : 6);
    const alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    final rand = Random();
    for (int i = 0; i < decoyCount; i++) {
      chars.add(alphabet[rand.nextInt(alphabet.length)]);
    }
    chars.shuffle(rand);

    bankLetters = List.generate(chars.length, (i) => {'id': i, 'char': chars[i], 'used': false});
    setState(() {});
    _speak(word);
  }

  void _onSelectBankLetter(int idx) {
    if (isSolved || bankLetters[idx]['used']) return;
    final emptySlot = answerSlots.indexOf(null);
    if (emptySlot == -1) return;

    setState(() {
      answerSlots[emptySlot] = bankLetters[idx]['char'];
      bankLetters[idx]['used'] = true;
    });
    _checkSolution();
  }

  void _onClearSlot(int slotIdx) {
    if (isSolved || answerSlots[slotIdx] == null) return;
    final char = answerSlots[slotIdx];
    final bankIdx = bankLetters.indexWhere((b) => b['used'] == true && b['char'] == char);
    setState(() {
      answerSlots[slotIdx] = null;
      if (bankIdx != -1) bankLetters[bankIdx]['used'] = false;
    });
  }

  void _checkSolution() {
    if (!answerSlots.contains(null) && answerSlots.join('') == currentWord.en) {
      setState(() {
        isSolved = true;
        coins += 10;
        if (!learnedWords.any((w) => w.en == currentWord.en)) {
          learnedWords.add(currentWord);
        }
        if (isChallengeActive) {
          challengeScore++;
          currentIndex++;
          Future.delayed(const Duration(milliseconds: 450), _loadWord);
        }
      });
      _speak(currentWord.en);
    }
  }

  void _startChallenge() {
    _timer?.cancel();
    setState(() {
      isChallengeActive = true;
      timeLeft = 60;
      challengeScore = 0;
    });
    _loadWord();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() => timeLeft--);
      } else {
        timer.cancel();
        setState(() => isChallengeActive = false);
        _showTimeUpDialog();
      }
    });
  }
  void _showTimeUpDialog() {
    final t = uiStrings[lang]!;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t['challenge']!),
        content: Text('Score: $challengeScore'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                isChallengeActive = true;
                timeLeft = 15;
              });
              _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
                if (timeLeft > 0) {
                  setState(() => timeLeft--);
                } else {
                  timer.cancel();
                  setState(() => isChallengeActive = false);
                }
              });
            },
            child: const Text('+15s (Watch Ad)'),
          ),
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  void _revealOneLetter() {
    if (isSolved || coins < 15) return;
    for (int i = 0; i < currentWord.en.length; i++) {
      if (answerSlots[i] != currentWord.en[i]) {
        final targetChar = currentWord.en[i];
        final bankIdx = bankLetters.indexWhere((b) => !b['used'] && b['char'] == targetChar);
        setState(() {
          coins -= 15;
          answerSlots[i] = targetChar;
          if (bankIdx != -1) bankLetters[bankIdx]['used'] = true;
        });
        _checkSolution();
        break;
      }
    }
  }

  void _revealFullWord() {
    if (isSolved || coins < 50) return;
    setState(() {
      coins -= 50;
      answerSlots = currentWord.en.split('');
      isSolved = true;
      if (!learnedWords.any((w) => w.en == currentWord.en)) {
        learnedWords.add(currentWord);
      }
    });
    _speak(currentWord.en);
  }

  void _openShop() {
    final t = uiStrings[lang]!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1B4B),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t['shop']!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              tileColor: Colors.teal.shade800,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              leading: const Icon(Icons.play_circle_fill, color: Colors.amber, size: 32),
              title: Text(t['freeAd']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              onTap: () {
                setState(() => coins += 50);
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 10),
            for (final pack in [
              {'coins': 250, 'price': '\$0.99'},
              {'coins': 700, 'price': '\$2.49'},
              {'coins': 2000, 'price': '\$4.99'},
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  tileColor: Colors.indigo.shade900,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  leading: const Icon(Icons.monetization_on, color: Colors.amber),
                  title: Text('${pack['coins']} Coins'),
                  trailing: FilledButton(
                    onPressed: () {
                      Navigator.pop(context);
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text(t['buy']!),
                          content: Text('${pack['coins']} Coins - ${pack['price']}'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                            FilledButton(
                              onPressed: () {
                                setState(() => coins += pack['coins'] as int);
                                Navigator.pop(context);
                              },
                              child: const Text('Confirm'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text(pack['price'] as String),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
  void _openDailyBonus() {
    final t = uiStrings[lang]!;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t['daily']!),
        content: const Text('🎁 +50 Coins Ready!'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() => coins += 50);
              Navigator.pop(context);
            },
            child: Text(t['claim']!),
          ),
          FilledButton(
            onPressed: () {
              setState(() => coins += 100);
              Navigator.pop(context);
            },
            child: Text(t['doubleAd']!),
          ),
        ],
      ),
    );
  }

  void _openVocab() {
    final t = uiStrings[lang]!;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1B4B),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('${t['vocab']!} (${learnedWords.length})', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: learnedWords.length,
                itemBuilder: (_, i) {
                  final w = learnedWords[i];
                  return ListTile(
                    leading: Text(w.emoji, style: const TextStyle(fontSize: 28)),
                    title: Text(w.en, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(w.translations[lang]!),
                    trailing: IconButton(icon: const Icon(Icons.volume_up), onPressed: () => _speak(w.en)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = uiStrings[lang]!;
    final isRtl = lang == 'fa' || lang == 'ar';
    final stageNum = (currentIndex % maxStages) + 1;

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF0B1120),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1E1B4B),
          title: Text(t['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            GestureDetector(
              onTap: _openShop,
              child: Chip(
                backgroundColor: Colors.amber.shade900,
                avatar: const Icon(Icons.add_circle, color: Colors.amber, size: 18),
                label: Text('$coins', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
            const SizedBox(width: 6),
            DropdownButton<String>(
              value: lang,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'fa', child: Text('فارسی')),
                DropdownMenuItem(value: 'ar', child: Text('العربية')),
                DropdownMenuItem(value: 'es', child: Text('Español')),
                DropdownMenuItem(value: 'tr', child: Text('Türkçe')),
              ],
              onChanged: (v) => setState(() => lang = v!),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: selectedCategory,
                      decoration: const InputDecoration(border: OutlineInputBorder(), contentPadding: EdgeInsets.symmetric(horizontal: 8)),
                      items: ['all', 'home', 'animals', 'body', 'everyday']
                          .map((c) => DropdownMenuItem(value: c, child: Text(t[c]!, style: const TextStyle(fontSize: 13))))
                          .toList(),
                      onChanged: (v) {
                        selectedCategory = v!;
                        currentIndex = 0;
                        _loadWord();
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: selectedDifficulty,
                      decoration: const InputDecoration(border: OutlineInputBorder(), contentPadding: EdgeInsets.symmetric(horizontal: 8)),
                      items: ['easy', 'normal', 'hard']
                          .map((d) => DropdownMenuItem(value: d, child: Text(t[d]!, style: const TextStyle(fontSize: 13))))
                          .toList(),
                      onChanged: (v) {
                        selectedDifficulty = v!;
                        currentIndex = 0;
                        _loadWord();
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: _openDailyBonus,
                      icon: const Icon(Icons.card_giftcard, size: 16),
                      label: Text(t['daily']!, style: const TextStyle(fontSize: 11)),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: _startChallenge,
                      icon: const Icon(Icons.timer, size: 16),
                      label: Text(isChallengeActive ? '$timeLeft s' : t['challenge']!, style: const TextStyle(fontSize: 11)),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: _openVocab,
                      icon: const Icon(Icons.menu_book, size: 16),
                      label: Text(t['vocab']!, style: const TextStyle(fontSize: 11)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${t['stage']!} $stageNum / $maxStages', style: const TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold)),
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(value: true, label: Text(t['modeImg']!, style: const TextStyle(fontSize: 11))),
                      ButtonSegment(value: false, label: Text(t['modeWord']!, style: const TextStyle(fontSize: 11))),
                    ],
                    selected: {isImageMode},
                    onSelectionChanged: (s) => setState(() => isImageMode = s.first),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [currentWord.cardColor.withOpacity(0.8), const Color(0xFF1E1B4B)]),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: currentWord.cardColor, width: 2),
                ),
                child: Column(
                  children: [
                    if (isImageMode)
                      Text(currentWord.emoji, style: const TextStyle(fontSize: 72))
                    else
                      Text(
                        currentWord.translations[lang]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    const SizedBox(height: 6),
                    IconButton.filled(
                      onPressed: () => _speak(currentWord.en),
                      icon: const Icon(Icons.volume_up, size: 26),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: List.generate(answerSlots.length, (i) {
                    return GestureDetector(
                      onTap: () => _onClearSlot(i),
                      child: Container(
                        width: 40,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSolved ? Colors.green.shade700 : const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: isSolved ? Colors.greenAccent : Colors.amberAccent, width: 2),
                        ),
                        child: Text(
                          answerSlots[i] ?? '',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const Spacer(),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: List.generate(bankLetters.length, (i) {
                    final used = bankLetters[i]['used'] as bool;
                    return ElevatedButton(
                      onPressed: used ? null : () => _onSelectBankLetter(i),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(44, 44),
                        padding: EdgeInsets.zero,
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(bankLetters[i]['char'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _revealOneLetter,
                      child: Text(t['hint1']!, style: const TextStyle(fontSize: 11)),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _revealFullWord,
                      child: Text(t['hintFull']!, style: const TextStyle(fontSize: 11)),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: FilledButton(
                      onPressed: isSolved
                          ? () {
                              currentIndex++;
                              _loadWord();
                            }
                          : null,
                      child: Text(t['next']!, style: const TextStyle(fontSize: 11)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
