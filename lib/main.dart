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
        colorSchemeSeed: Colors.indigo,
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
  final IconData icon;
  final Map<String, String> translations;

  const WordItem({
    required this.en,
    required this.category,
    required this.difficulty,
    required this.icon,
    required this.translations,
  });
}

const List<WordItem> wordDatabase = [
  WordItem(en: 'BED', category: 'home', difficulty: 'easy', icon: Icons.bed, translations: {'en': 'Furniture for sleeping', 'fa': 'تخت خواب', 'ar': 'سرير', 'es': 'Cama', 'tr': 'Yatak'}),
  WordItem(en: 'CUP', category: 'home', difficulty: 'easy', icon: Icons.coffee, translations: {'en': 'Container for drinking', 'fa': 'فنجان', 'ar': 'كوب', 'es': 'Taza', 'tr': 'Fincan'}),
  WordItem(en: 'LAMP', category: 'home', difficulty: 'easy', icon: Icons.light, translations: {'en': 'Device giving light', 'fa': 'چراغ / لامپ', 'ar': 'مصباح', 'es': 'Lámpara', 'tr': 'Lamba'}),
  WordItem(en: 'CHAIR', category: 'home', difficulty: 'normal', icon: Icons.chair, translations: {'en': 'Seat for one person', 'fa': 'صندلی', 'ar': 'كرسي', 'es': 'Silla', 'tr': 'Sandalye'}),
  WordItem(en: 'MIRROR', category: 'home', difficulty: 'normal', icon: Icons.crop_portrait, translations: {'en': 'Reflects your image', 'fa': 'آینه', 'ar': 'مرآة', 'es': 'Espejo', 'tr': 'Ayna'}),
  WordItem(en: 'CURTAIN', category: 'home', difficulty: 'hard', icon: Icons.curtains, translations: {'en': 'Cloth over a window', 'fa': 'پرده', 'ar': 'ستارة', 'es': 'Cortina', 'tr': 'Perde'}),
  WordItem(en: 'CAT', category: 'animals', difficulty: 'easy', icon: Icons.pets, translations: {'en': 'Small furry pet', 'fa': 'گربه', 'ar': 'قطة', 'es': 'Gato', 'tr': 'Kedi'}),
  WordItem(en: 'DOG', category: 'animals', difficulty: 'easy', icon: Icons.cruelty_free, translations: {'en': 'Loyal barking pet', 'fa': 'سگ', 'ar': 'كلب', 'es': 'Perro', 'tr': 'Köpek'}),
  WordItem(en: 'BIRD', category: 'animals', difficulty: 'easy', icon: Icons.flutter_dash, translations: {'en': 'Animal with wings', 'fa': 'پرنده', 'ar': 'طائر', 'es': 'Pájaro', 'tr': 'Kuş'}),
  WordItem(en: 'RABBIT', category: 'animals', difficulty: 'normal', icon: Icons.pest_control_rodent, translations: {'en': 'Animal with long ears', 'fa': 'خرگوش', 'ar': 'أرنب', 'es': 'Conejo', 'tr': 'Tavşan'}),
  WordItem(en: 'ELEPHANT', category: 'animals', difficulty: 'hard', icon: Icons.forest, translations: {'en': 'Huge grey animal', 'fa': 'فیل', 'ar': 'فيل', 'es': 'Elefante', 'tr': 'Fil'}),
  WordItem(en: 'EYE', category: 'body', difficulty: 'easy', icon: Icons.visibility, translations: {'en': 'Organ for seeing', 'fa': 'چشم', 'ar': 'عين', 'es': 'Ojo', 'tr': 'Göz'}),
  WordItem(en: 'HAND', category: 'body', difficulty: 'easy', icon: Icons.back_hand, translations: {'en': 'End of arm with fingers', 'fa': 'دست', 'ar': 'يد', 'es': 'Mano', 'tr': 'El'}),
  WordItem(en: 'HEART', category: 'body', difficulty: 'normal', icon: Icons.favorite, translations: {'en': 'Organ pumping blood', 'fa': 'قلب', 'ar': 'قلب', 'es': 'Corazón', 'tr': 'Kalp'}),
  WordItem(en: 'SHOULDER', category: 'body', difficulty: 'hard', icon: Icons.accessibility_new, translations: {'en': 'Joint connecting arm', 'fa': 'شانه', 'ar': 'كتف', 'es': 'Hombro', 'tr': 'Omuz'}),
  WordItem(en: 'KEY', category: 'everyday', difficulty: 'easy', icon: Icons.vpn_key, translations: {'en': 'Opens a lock', 'fa': 'کلید', 'ar': 'مفتاح', 'es': 'Llave', 'tr': 'Anahtar'}),
  WordItem(en: 'WATCH', category: 'everyday', difficulty: 'normal', icon: Icons.watch, translations: {'en': 'Worn on the wrist', 'fa': 'ساعت مچی', 'ar': 'ساعة يد', 'es': 'Reloj', 'tr': 'Kol saati'}),
  WordItem(en: 'CAMERA', category: 'everyday', difficulty: 'normal', icon: Icons.camera_alt, translations: {'en': 'Takes photographs', 'fa': 'دوربین', 'ar': 'كاميرا', 'es': 'Cámara', 'tr': 'Kamera'}),
  WordItem(en: 'UMBRELLA', category: 'everyday', difficulty: 'hard', icon: Icons.umbrella, translations: {'en': 'Protects from rain', 'fa': 'چتر', 'ar': 'مظلة', 'es': 'Paraguas', 'tr': 'Şemsiye'}),
];
const Map<String, Map<String, String>> uiStrings = {
  'en': {'title': 'PictoSpell', 'next': 'Next Word', 'hint1': '1 Letter (15)', 'hintFull': 'Full Word (50)', 'modeImg': 'Image Mode', 'modeWord': 'Word Mode', 'all': 'All Categories', 'home': 'Home Items', 'animals': 'Animals', 'body': 'Body Parts', 'everyday': 'Everyday', 'easy': 'Easy', 'normal': 'Normal', 'hard': 'Hard'},
  'fa': {'title': 'پیکتواسپل', 'next': 'کلمه بعدی', 'hint1': 'یک حرف (۱۵)', 'hintFull': 'کل کلمه (۵۰)', 'modeImg': 'حالت تصویر', 'modeWord': 'حالت کلمه', 'all': 'همه دسته‌ها', 'home': 'وسایل خانه', 'animals': 'حیوانات', 'body': 'اعضای بدن', 'everyday': 'وسایل روزمره', 'easy': 'آسان', 'normal': 'متوسط', 'hard': 'سخت'},
  'ar': {'title': 'بيكتوسبيل', 'next': 'الكلمة التالية', 'hint1': 'حرف واحد (15)', 'hintFull': 'الكلمة كاملة (50)', 'modeImg': 'وضع الصورة', 'modeWord': 'وضع الكلمة', 'all': 'كل الفئات', 'home': 'أدوات المنزل', 'animals': 'الحيوانات', 'body': 'أعضاء الجسم', 'everyday': 'أدوات يومية', 'easy': 'سهل', 'normal': 'متوسط', 'hard': 'صعب'},
  'es': {'title': 'PictoSpell', 'next': 'Siguiente', 'hint1': '1 Letra (15)', 'hintFull': 'Palabra (50)', 'modeImg': 'Modo Imagen', 'modeWord': 'Modo Palabra', 'all': 'Todas', 'home': 'Hogar', 'animals': 'Animales', 'body': 'Cuerpo', 'everyday': 'Cotidiano', 'easy': 'Fácil', 'normal': 'Normal', 'hard': 'Difícil'},
  'tr': {'title': 'PictoSpell', 'next': 'Sonraki', 'hint1': '1 Harf (15)', 'hintFull': 'Tam Kelime (50)', 'modeImg': 'Resim Modu', 'modeWord': 'Kelime Modu', 'all': 'Tümü', 'home': 'Ev Eşyaları', 'animals': 'Hayvanlar', 'body': 'Vücut', 'everyday': 'Günlük', 'easy': 'Kolay', 'normal': 'Orta', 'hard': 'Zor'},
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

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadWord();
  }

  Future<void> _initTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
  }

  Future<void> _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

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
      });
      _speak(currentWord.en);
    }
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
    });
    _speak(currentWord.en);
  }
  @override
  Widget build(BuildContext context) {
    final t = uiStrings[lang]!;
    final isRtl = lang == 'fa' || lang == 'ar';

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF0F172A),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1E293B),
          title: Text(t['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            Chip(
              avatar: const Icon(Icons.monetization_on, color: Colors.amber, size: 18),
              label: Text('$coins', style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 8),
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
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: selectedCategory,
                      decoration: const InputDecoration(border: OutlineInputBorder(), contentPadding: EdgeInsets.symmetric(horizontal: 10)),
                      items: ['all', 'home', 'animals', 'body', 'everyday']
                          .map((c) => DropdownMenuItem(value: c, child: Text(t[c]!)))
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
                      decoration: const InputDecoration(border: OutlineInputBorder(), contentPadding: EdgeInsets.symmetric(horizontal: 10)),
                      items: ['easy', 'normal', 'hard']
                          .map((d) => DropdownMenuItem(value: d, child: Text(t[d]!)))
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
              const SizedBox(height: 12),
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment(value: true, label: Text(t['modeImg']!), icon: const Icon(Icons.image)),
                  ButtonSegment(value: false, label: Text(t['modeWord']!), icon: const Icon(Icons.translate)),
                ],
                selected: {isImageMode},
                onSelectionChanged: (s) => setState(() => isImageMode = s.first),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF312E81), Color(0xFF1E1B4B)]),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.indigoAccent.withOpacity(0.5)),
                ),
                child: Column(
                  children: [
                    if (isImageMode)
                      Icon(currentWord.icon, size: 84, color: Colors.amberAccent)
                    else
                      Text(
                        currentWord.translations[lang]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    const SizedBox(height: 12),
                    IconButton.filledTonal(
                      onPressed: () => _speak(currentWord.en),
                      icon: const Icon(Icons.volume_up, size: 28),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(answerSlots.length, (i) {
                    return GestureDetector(
                      onTap: () => _onClearSlot(i),
                      child: Container(
                        width: 44,
                        height: 48,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSolved ? Colors.green.shade700 : const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: isSolved ? Colors.greenAccent : Colors.indigoAccent, width: 2),
                        ),
                        child: Text(
                          answerSlots[i] ?? '',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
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
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(bankLetters.length, (i) {
                    final used = bankLetters[i]['used'] as bool;
                    return ElevatedButton(
                      onPressed: used ? null : () => _onSelectBankLetter(i),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(48, 48),
                        padding: EdgeInsets.zero,
                        backgroundColor: Colors.indigo,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(bankLetters[i]['char'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _revealOneLetter,
                      child: Text(t['hint1']!, style: const TextStyle(fontSize: 12)),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _revealFullWord,
                      child: Text(t['hintFull']!, style: const TextStyle(fontSize: 12)),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: FilledButton(
                      onPressed: isSolved
                          ? () {
                              currentIndex++;
                              _loadWord();
                            }
                          : null,
                      child: Text(t['next']!, style: const TextStyle(fontSize: 12)),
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
