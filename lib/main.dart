import 'package:flutter/material.dart';
import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(const MaterialApp(home: GirisEkrani(), debugShowCheckedModeBanner: false));

// --- GİRİŞ EKRANI ---
class GirisEkrani extends StatelessWidget {
  const GirisEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A), 
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500, maxHeight: 800),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: AssetImage('images/giris_arka_plan.png'),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Align(
                alignment: const Alignment(0, 0.85), 
                child: SizedBox(
                  width: 200,
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orangeAccent,
                      foregroundColor: Colors.white,
                      elevation: 8,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const BolumSecmeEkrani()),
                    ),
                    child: const Text("BAŞLA", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- BÖLÜM SEÇME EKRANI (KİTAP SAYFASI YAPISI) ---
class BolumSecmeEkrani extends StatelessWidget {
  const BolumSecmeEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Arka planı kütüphane veya ahşap masa rengi yapalım
      backgroundColor: const Color(0xFF3E2723), 
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5DC), // Eskitilmiş kağıt rengi (Bej)
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20, spreadRadius: 5),
              // Kitap sayfa efekti için gölge
              const BoxShadow(color: Colors.white24, offset: Offset(-5, 0), blurRadius: 1),
            ],
            // Sayfa dokusu efekti
            border: Border.all(color: const Color(0xFFD7CCC8), width: 2),
          ),
          child: Stack(
            children: [
              // Kitabın ortasındaki dikiş/katlanma çizgisi
              Align(
                alignment: Alignment.center,
                child: Container(
                  width: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.black12, Colors.black26, Colors.black12],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ),
              
              // KESİK YOL ÇİZGİSİ (Kitap üzerine çizilmiş gibi)
              Positioned.fill(
                child: CustomPaint(painter: KitapYolRessami()),
              ),
              
              Column(
                children: [
                  const SizedBox(height: 30),
                  const Text(
                    "İÇİNDEKİLER",
                    style: TextStyle(
                      fontFamily: 'Serif', 
                      fontSize: 28, 
                      fontWeight: FontWeight.bold, 
                      color: Color(0xFF5D4037),
                      letterSpacing: 4
                    ),
                  ),
                  const Text("Türkçe Serüveni Kitabı", style: TextStyle(color: Colors.brown, fontStyle: FontStyle.italic)),
                  const Divider(indent: 50, endIndent: 50, color: Colors.brown, thickness: 1),
                  
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        // Sayfanın soluna ve sağına dağıt (Kitap düzeni)
                        double hizalama = (index % 2 == 0) ? -0.6 : 0.6;
                        
                        return Align(
                          alignment: Alignment(hizalama, 0),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 25),
                            child: GestureDetector(
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => OyunEkrani(baslangicBolum: index + 1)),
                              ),
                              child: Column(
                                children: [
                                  // Bölüm Numarası (Mühür gibi)
                                  Container(
                                    width: 65,
                                    height: 65,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFA52A2A),
                                      shape: BoxShape.circle,
                                      border: Border.all(color: const Color(0xFF5D4037), width: 3),
                                      boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 5)],
                                    ),
                                    child: Center(
                                      child: Text("${index + 1}", 
                                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  // Kitap yazısı stili
                                  Text(
                                    "BÖLÜM ${index + 1}", 
                                    style: const TextStyle(
                                      color: Color(0xFF3E2723), 
                                      fontWeight: FontWeight.bold, 
                                      fontSize: 14,
                                      decoration: TextDecoration.underline
                                    )
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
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

// --- KİTAP ÜZERİNDEKİ KESİK YOL ---
class KitapYolRessami extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.brown.withOpacity(0.4) // Kurşun kalem/mürekkep izi gibi
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    var path = Path();
    
    // Kitap sayfaları arasında dolanan yol
    path.moveTo(size.width * 0.22, size.height * 0.85); 
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.80, size.width * 0.78, size.height * 0.70);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.60, size.width * 0.22, size.height * 0.50);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.40, size.width * 0.78, size.height * 0.30);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.20, size.width * 0.22, size.height * 0.15);

    // Kesik çizgi çizimi
    double dashWidth = 8.0;
    double dashSpace = 6.0;
    double distance = 0.0;

    for (var measure in path.computeMetrics()) {
      while (distance < measure.length) {
        canvas.drawPath(
          measure.extractPath(distance, distance + dashWidth),
          paint,
        );
        distance += dashWidth + dashSpace;
      }
      distance = 0;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
// --- OYUN EKRANI VE SORU HAVUZU (AYNEN KORUNDU) ---
class OyunEkrani extends StatefulWidget {
  final int baslangicBolum;
  const OyunEkrani({super.key, required this.baslangicBolum});
  @override
  State<OyunEkrani> createState() => _OyunEkraniState();
}

class _OyunEkraniState extends State<OyunEkrani> {
  final AudioPlayer _efektPlayer = AudioPlayer(); 
  late AudioPlayer _bgmPlayer; 
  late ConfettiController _confettiController;

  final Map<int, List<Map<String, dynamic>>> soruHavuzu = {
    1: [
      {"soru": "'Bu kokuyla burnumun direği sızladı.' cümlesinde 'SIZLADI' kelimesi hangi anlamdadır?", "cevap": "MECAZ", "harfler": "MECAZ"},
      {"soru": "'Uçağın kanadı havada sallandı.' cümlesindeki 'KANAT' hangi anlamdadır?", "cevap": "YANANLAM", "harfler": "YANANLAM"},
      {"soru": "'Sert bir kayaya çarptık.' cümlesindeki 'SERT' kelimesi hangi anlamdadır?", "cevap": "GERÇEK", "harfler": "GERÇEK"},
      {"soru": "'Yüz' kelimesi sayı, chre ve eylem olduğu için nasıl bir kelimedir?", "cevap": "EŞSESLİ", "harfler": "EŞSESLİ"},
      {"soru": "'Vatan' kelimesinin eş anlamlısı nedir?", "cevap": "YURT", "harfler": "YURT"},
      {"soru": "'Geri' kelimesinin zıt anlamlısı nedir?", "cevap": "İLERİ", "harfler": "İLERİ"},
      {"soru": "'Abuk sabuk' konuşma derken kullanılan kelime grubuna ne denir?", "cevap": "İKİLEME", "harfler": "İKİLEME"},
      {"soru": "'Gözden düşmek' ifadesi anlamca neyi ifade eder?", "cevap": "DEYİM", "harfler": "DEYİM"},
      {"soru": "'Pırıl pırıl' ikilemesi cümleye hangi anlamı katar?", "cevap": "PARLAK", "harfler": "PARLAK"},
      {"soru": "'Çok çalıştım LAKİN başaramadım.' cümlesinde 'Lakin' ne ifadesidir?", "cevap": "GEÇİŞ", "harfler": "GEÇİŞ"},
      {"soru": "'Özellikle', 'Hatta', 'Üstelik' gibi kelimeler neyi belirtir?", "cevap": "DESTEK", "harfler": "DESTEK"},
      {"soru": "'Kısacası' kelimesi cümlede neyi temsil eder?", "cevap": "ÖZET", "harfler": "ÖZET"},
      {"soru": "'Seni göreyim DİYE geldim.' cümlesinde hangi anlam ilişkisi vardır?", "cevap": "AMAÇ", "harfler": "AMAÇ"},
      {"soru": "'Yağmur yağınca maç iptal oldu.' cümlesinde hangi ilişki vardır?", "cevap": "NEDEN", "harfler": "NEDEN"},
      {"soru": "'Ödevini yaparsan dışarı çıkabilirsin.' cümlesi ne bildirir?", "cevap": "KOŞUL", "harfler": "KOŞUL"},
      {"soru": "'En güzel mevsim ilkbahardır.' cümlesi nasıl bir anlatımdır?", "cevap": "ÖZNEL", "harfler": "ÖZNEL"},
      {"soru": "'Su 100 derecede kaynar.' cümlesi nasıl bir anlatımdır?", "cevap": "NESNEL", "harfler": "NESNEL"},
      {"soru": "'Yazarın son kitabı 200 sayfadır.' cümlesi nasıl bir yargıdır?", "cevap": "NESNEL", "harfler": "NESNEL"},
      {"soru": "'Ağlamaktan gözyaşları sel oldu.' cümlesinde hangi sanat vardır?", "cevap": "ABARTMA", "harfler": "ABARTMA"},
      {"soru": "'Zavallı kedi çok üşümüş.' cümlesinde hangi anlatım vardır?", "cevap": "DUYGUSAL", "harfler": "DUYGUSAL"},
      {"soru": "'Seni görünce dünyalar benim oldu.' cümlesi neye örnektir?", "cevap": "ABARTMA", "harfler": "ABARTMA"},
      {"soru": "'Okul' denince akla gelen 'öğretmen-ders-sınıf' ilişkisine ne denir?", "cevap": "ÇAĞRIŞIM", "harfler": "ÇAĞRIŞIM"},
      {"soru": "'Çiçek' genel bir kavramsa, 'Gül' nasıl bir kavramdır?", "cevap": "ÖZEL", "harfler": "ÖZEL"},
      {"soru": "'Sebze' kelimesinin çağrıştırdığı bir yiyecek?", "cevap": "ISPANAK", "harfler": "ISPANAK"},
    ],
    2: [
      {"soru": "'Çok sevinmek' anlamındaki deyim: Etekleri zil ...?", "cevap": "ÇALMAK", "harfler": "ÇALMAK"},
      {"soru": "'Öfkeyle kalkan .... ile oturur.' atasözünde boşluk nedir?", "cevap": "ZARAR", "harfler": "ZARAR"},
      {"soru": "'Göz boyamak' deyiminde hangi eylem anlatılır?", "cevap": "KANDIRMA", "harfler": "KANDIRMA"},
      {"soru": "'Türkçe'nin' kelimesindeki hata nedir? (Kesme kullanılmaz çünkü o bir ... ekidir)", "cevap": "YAPIM", "harfler": "YAPIM"},
      {"soru": "'HERŞEY' kelimesinin doğru yazılışı nedir? (Şey her zaman ... yazılır)", "cevap": "AYRI", "harfler": "AYRI"},
      {"soru": "'19 Mayıs 1919'da' tarihlerin yazımında ay ismi nasıl başlar?", "cevap": "BÜYÜK", "harfler": "BÜYÜK"},
      {"soru": "Bir paragrafta üzerinde en çok durulan şeye ne denir?", "cevap": "KONU", "harfler": "KONU"},
      {"soru": "Metnin içeriğini en iyi yansıtan kelime grubuna ne denir?", "cevap": "BAŞLIK", "harfler": "BAŞLIK"},
      {"soru": "Paragraftaki düşünceyi destekleyen yan fikirlere ne denir?", "cevap": "YARDIMCI", "harfler": "YARDIMCI"},
      {"soru": "Olayın geçtiği yer, zaman, kişiler ve olayın kendisine ne denir?", "cevap": "UNSUR", "harfler": "UNSUR"},
      {"soru": "Olağanüstü olayların ve kahramanların olduğu metin türü?", "cevap": "MASAL", "harfler": "MASAL"},
      {"soru": "Bilgi vermek amacıyla yazılan metinlere ne denir?", "cevap": "ÖĞRETİCİ", "harfler": "ÖĞRETİCİ"},
      {"soru": "Metindeki 'Nerede, Nasıl, Ne Zaman, Niçin, Ne, Kim' sorularına ne denir?", "cevap": "SORULAR", "harfler": "SORULAR"},
      {"soru": "Ali, Veli'den uzundur; Veli, Can'dan uzundur. En kısa kimdir?", "cevap": "CAN", "harfler": "CAN"},
      {"soru": "Pazartesi'den sonraki 3. gün hangisidir?", "cevap": "PERŞEMBE", "harfler": "PERŞEMBE"},
      {"soru": "Şiirde okura hissettirilmek istenen temel duyguya ne denir?", "cevap": "ANA", "harfler": "ANA"},
      {"soru": "Şiirin her bir satırına verilen ad?", "cevap": "DİZE", "harfler": "DİZE"},
      {"soru": "Dört dizelik şiir bölümlerine ne denir?", "cevap": "KITA", "harfler": "KITA"},
      {"soru": "Bir verinin çizgi veya sütunla gösterilmesine ne denir?", "cevap": "GRAFİK", "harfler": "GRAFİK"},
      {"soru": "Levhalardaki sembollerin anlamını çözme işlemine ne denir?", "cevap": "YORUMLAMA", "harfler": "YORUMLAMA"},
      {"soru": "Görselin ne anlattığını kısaca ifade etmeye ne denir?", "cevap": "ÖZETLEME", "harfler": "ÖZETLEME"},
      {"soru": "Paragrafın sonuna getirilen ve düşünceyi bağlayan cümleye ne denir?", "cevap": "SONUÇ", "harfler": "SONUÇ"},
      {"soru": "Metinde anlatılanlardan yeni bir fikir çıkarma işine ne denir?", "cevap": "YORUM", "harfler": "YORUM"},
      {"soru": "Bir metni kendi cümlelerinle daha kısa anlatmaya ne denir?", "cevap": "ÖZET", "harfler": "ÖZET"},
    ],
    3: [
      {"soru": "'Aslan gibi kuvvetli bir çocuk' cümlesindeki söz sanatı nedir?", "cevap": "BENZETME", "harfler": "BENZETME"},
      {"soru": "'Güneş bize gülümsedi' cümlesinde hangi sanat vardır?", "cevap": "KİŞİLEŞTİRME", "harfler": "KİŞİLEŞTİRME"},
      {"soru": "'Pamuk gibi elleri vardı' cümlesinde eller neye benzetilmiştir?", "cevap": "PAMUK", "harfler": "PAMUK"},
      {"soru": "'Bulutlar ağlıyor' cümlesinde insana ait hangi özellik buluta verilmiştir?", "cevap": "AĞLAMA", "harfler": "AĞLAMA"},
      {"soru": "'Bunu kim yaptı(?)' cümlesinde parantez içine ne gelmelidir?", "cevap": "SORUİŞARETİ", "harfler": "SORUİŞARETİ"},
      {"soru": "'Eyvah, yangın var(!)' cümlesinde hangi işaret heyecan bildirir?", "cevap": "ÜNLEM", "harfler": "ÜNLEM"},
      {"soru": "Özel isimlere gelen ekleri ayırmak için ne kullanılır?", "cevap": "KESME", "harfler": "KESME"},
      {"soru": "Sevinç, korku, şaşma gibi duyguları belirten işaret?", "cevap": "ÜNLEM", "harfler": "ÜNLEM"},
      {"soru": "Başka birinden aktarılan sözler hangi işaret içine alınır?", "cevap": "TIRNAK", "harfler": "TIRNAK"},
      {"soru": "Cümledeki ek açıklamalar veya kelimenin eş anlamlısı neyin içine yazılır?", "cevap": "YAYAYRAÇ", "harfler": "YAYAYRAÇ"},
      {"soru": "Tiyatro eserlerinde hareketleri belirtmek için ne kullanılır?", "cevap": "PARANTEZ", "harfler": "PARANTEZ"},
      {"soru": "Satır sonuna sığmayan kelimeleri bölmek için ne kullanılır?", "cevap": "KISACİZGİ", "harfler": "KISACİZGİ"},
      {"soru": "Karşılıklı konuşmalarda cümlenin başında ne kullanılır?", "cevap": "UZUNÇİZGİ", "harfler": "UZUNÇİZGİ"},
      {"soru": "Adres yazarken apartman numarası ile daire arasına ne konur?", "cevap": "EĞİKÇİZGİ", "harfler": "EĞİKÇİZGİ"},
      {"soru": "Kelimeyi hecelerine ayırmak için hangi çizgiyi kullanırız?", "cevap": "KISA", "harfler": "KISA"},
      {"soru": "İnternet sitelerinin (http://) adreslerinde hangi çizgi bulunur?", "cevap": "EĞİK", "harfler": "EĞİK"},
      {"soru": "Ankara-İstanbul yolu derken aradaki işaret nedir?", "cevap": "KISACİZGİ", "harfler": "KISACİZGİ"},
      {"soru": "Konuşma çizgisinin diğer adı nedir?", "cevap": "UZUNÇİZGİ", "harfler": "UZUNÇİZGİ"},
    ],
    4: [
      {"soru": "'Mutluluk' kelimesi beş duyu organıyla algılanamadığı için nasıl bir isimdir?", "cevap": "SOYUT", "harfler": "SOYUT"},
      {"soru": "'Sıra' kelimesi beş duyu organıyla algılandığı için nasıl bir isimdir?", "cevap": "SOMUT", "harfler": "SOMUT"},
      {"soru": "'Deste' veya 'Ordu' gibi çokluk eki almadan birden çok varlığı karşılayan isim?", "cevap": "TOPLULUK", "harfler": "TOPLULUK"},
      {"soru": "'Ankara' veya 'Ali' gibi sadece tek bir varlığı karşılayan isim türü?", "cevap": "ÖZEL", "harfler": "ÖZEL"},
      {"soru": "Aynı türden varlıkları karşılayan (kedi, ağaç, masa) isimlere ne denir?", "cevap": "CİNS", "harfler": "CİNS"},
      {"soru": "İsimlere gelen '-lar / -ler' ekine ne eki denir?", "cevap": "ÇOĞUL", "harfler": "ÇOĞUL"},
      {"soru": "'Kırmızı kalem' tamlamasında 'Kırmızı' ismin hangi özelliğini bildirir?", "cevap": "RENK", "harfler": "RENK"},
      {"soru": "'Yuvarlak masa' tamlamasında 'Yuvarlak' ismin neyini belirtir?", "cevap": "BİÇİM", "harfler": "BİÇİM"},
      {"soru": "'Şu çocuk' cümlesinde 'Şu' kelimesi ismi hangi yolla belirtir?", "cevap": "İŞARET", "harfler": "İŞARET"},
      {"soru": "'Üç elma' tamlamasında 'Üç' ismi hangi yönden belirtir?", "cevap": "SAYI", "harfler": "SAYI"},
      {"soru": "'Hangi yol?' cümlesinde 'Hangi' kelimesi ne sıfatıdır?", "cevap": "SORU", "harfler": "SORU"},
      {"soru": "'Bazı insanlar' cümlesinde tam belli olmayan miktarı bildiren sıfat?", "cevap": "BELGİSİZ", "harfler": "BELGİSİZ"},
      {"soru": "'Ali geldi' yerine 'O geldi' dersek 'O' ne olur?", "cevap": "ZAMİR", "harfler": "ZAMİR"},
      {"soru": "'Ben, sen, o, biz, siz, onlar' hangi zamir türüdür?", "cevap": "KİŞİ", "harfler": "KİŞİ"},
      {"soru": "'Bunu masaya koy' cümlesinde 'Bunu' ne zamiridir?", "cevap": "İŞARET", "harfler": "İŞARET"},
      {"soru": "'Herkes dışarı çıksın' cümlesinde kim olduğu belli olmayan zamir?", "cevap": "BELGİSİZ", "harfler": "BELGİSİZ"},
      {"soru": "'Pazardan ne aldın?' cümlesinde 'Ne' hangi tür zamirdir?", "cevap": "SORU", "harfler": "SORU"},
      {"soru": "İsmin yerini tutan kelimelerin genel adı nedir?", "cevap": "ADIL", "harfler": "ADIL"},
      {"soru": "'En, daha, kadar' kelimeleri cümleye hangi anlamı katar?", "cevap": "KIYAS", "harfler": "KIYAS"},
      {"soru": "'Senin gibi çalışkan' cümlesinde 'Gibi' ne anlamı katar?", "cevap": "BENZERLİK", "harfler": "BENZERLİK"},
      {"soru": "'Özetle', 'Sonuç olarak' ifadeleri hangi işlevi görür?", "cevap": "ÖZETLEME", "harfler": "ÖZETLEME"},
      {"soru": "'Buz gibi soğuk su' cümlesindeki 'Gibi' ne edatıdır?", "cevap": "BENZETME", "harfler": "BENZETME"},
      {"soru": "'Sınıfın en uzunu odur' cümlesinde hangi işlev vardır?", "cevap": "KARŞILAŞTIRMA", "harfler": "KARŞILAŞTIRMA"},
      {"soru": "'Kısacası' kelimesi düşünceyi ne yapar?", "cevap": "BAĞLAR", "harfler": "BAĞLAR"},
    ],
    5: [
      {"soru": "'Savaş ve barış' kitap adındaki 've' bağlacı nasıl yazılmalıdır?", "cevap": "KÜÇÜK", "harfler": "KÜÇÜK"},
      {"soru": "Belirli bir tarih bildiren ay ve gün adları nasıl başlar?", "cevap": "BÜYÜK", "harfler": "BÜYÜK"},
      {"soru": "'Van gölü' tamlamasında 'gölü' kelimesi nasıl başlamalıdır?", "cevap": "BÜYÜK", "harfler": "BÜYÜK"},
      {"soru": "'Arapça' veya 'İngilizce' gibi dil isimleri nasıl yazılır?", "cevap": "BÜYÜK", "harfler": "BÜYÜK"},
      {"soru": "Özel isme dahil olmayan 'gazetesi, tablosu' gibi sözler nasıl başlar?", "cevap": "KÜÇÜK", "harfler": "KÜÇÜK"},
      {"soru": "Makam, mevki ve unvan sözleri (Vali, Kaymakam vb.) nasıl yazılır?", "cevap": "BÜYÜK", "harfler": "BÜYÜK"},
      {"soru": "Birden fazla kelimeden oluşan sayılar (on beş vb.) nasıl yazılır?", "cevap": "AYRI", "harfler": "AYRI"},
      {"soru": "Parasal işlemlerde (çek, senet) sayılar nasıl yazılır?", "cevap": "BİTİŞİK", "harfler": "BİTİŞİK"},
      {"soru": "Üleştirme sayıları (ikişer, beşer) rakamla mı yazıyla mı yazılır?", "cevap": "YAZIYLA", "harfler": "YAZIYLA"},
      {"soru": "Saat ve dakikalar metin içinde nasıl yazılabilir?", "cevap": "YAZIYLA", "harfler": "YAZIYLA"},
      {"soru": "Sıra sayıları (1'inci vb.) ek getirilirken neye bakılır?", "cevap": "OKUNUŞA", "harfler": "OKUNUŞA"},
      {"soru": "Rakamla yazılan bir sayıya gelen ek ne ile ayrılır?", "cevap": "KESME", "harfler": "KESME"},
    ],
    6: [
      {"soru": "Tamamlanmış cümlelerin sonuna ne konur?", "cevap": "NOKTA", "harfler": "NOKTA"},
      {"soru": "Sıralı cümleleri veya eş görevli kelimeleri ayırmak için ne kullanılır?", "cevap": "VİRGÜL", "harfler": "VİRGÜL"},
      {"soru": "Tarihlerin yazımında gün, ay ve yıl arasına ne konur?", "cevap": "NOKTA", "harfler": "NOKTA"},
      {"soru": "Hitap kelimelerinden sonra (Sayın Başkan,) ne kullanılır?", "cevap": "VİRGÜL", "harfler": "VİRGÜL"},
      {"soru": "Matematikte çarpma işareti yerine ne kullanılır?", "cevap": "NOKTA", "harfler": "NOKTA"},
      {"soru": "Sözde soru cümlelerinin (Neden olmasın?) sonuna ne konur?", "cevap": "SORU", "harfler": "SORU"},
      {"soru": "Küçümseme veya alay bildirmek için yay ayraç içinde ne kullanılır?", "cevap": "ÜNLEM", "harfler": "ÜNLEM"},
      {"soru": "Bilinmeyen veya şüpheli tarihler yerine ne kullanılır?", "cevap": "SORU", "harfler": "SORU"},
      {"soru": "Seslenme ve hitaplarda (Dur, yolcu!) ne kullanılır?", "cevap": "ÜNLEM", "harfler": "ÜNLEM"},
      {"soru": "Korku, acı, heyecan bildiren cümlelerin sonuna ne konur?", "cevap": "ÜNLEM", "harfler": "ÜNLEM"},
      {"soru": "Kendisinden sonra örnek verilecek cümleden sonra ne konur?", "cevap": "İKİNOKTA", "harfler": "İKİNOKTA"},
      {"soru": "Benzer örneklerin devam ettiğini bildirmek için ne kullanılır?", "cevap": "ÜÇNOKTA", "harfler": "ÜÇNOKTA"},
      {"soru": "Kelimeler arasında 've, ile, arası' anlamı katmak için ne kullanılır?", "cevap": "KISACİZGİ", "harfler": "KISACİZGİ"},
      {"soru": "Karşılıklı konuşmalarda konuşan kişinin adından sonra ne konur?", "cevap": "İKİNOKTA", "harfler": "İKİNOKTA"},
      {"soru": "Kaba sayıldığı için söylenmeyen kelimelerin yerine ne konur?", "cevap": "ÜÇNOKTA", "harfler": "ÜÇNOKTA"},
      {"soru": "Özel isimlere getirilen durum eklerini ayırmak için ne kullanılır?", "cevap": "KESME", "harfler": "KESME"},
      {"soru": "Satır başında konuşmaları belirtmek için kullanılan uzun çizgi?", "cevap": "KONUŞMA", "harfler": "KONUŞMA"},
      {"soru": "Kısaltmalara (TDK'den) gelen ekler ne ile ayrılır?", "cevap": "KESME", "harfler": "KESME"},
      {"soru": "Sayılara gelen ekleri ayırmak için ne kullanılır?", "cevap": "KESME", "harfler": "KESME"},
      {"soru": "Edebi eserlerde konuşma çizgisinin diğer adı nedir?", "cevap": "UZUNÇİZGİ", "harfler": "UZUNÇİZGİ"},
    ],
  };

  int soruIndex = 0;
  int puan = 0;
  List<Map<String, dynamic>> mevcutSorular = [];
  List<String> carkHarfleri = [];
  List<int> secilenler = [];
  Offset? parmak;
  final Map<int, Offset> harfPozlari = {};
  String kelime = "";

  @override
  void initState() {
    super.initState();
    _bgmPlayer = AudioPlayer();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    uniteYukle(widget.baslangicBolum);
    _arkaPlanMuziginiCal();
  }

  void _arkaPlanMuziginiCal() async {
    try {
      await _bgmPlayer.setSource(UrlSource('assets/sounds/arka_plan.mp3'));
      await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgmPlayer.setVolume(0.2);
      await _bgmPlayer.resume();
    } catch (e) {
      debugPrint("BGM Hatası: $e");
    }
  }

  void uniteYukle(int no) {
    List<Map<String, dynamic>> secilenBolumSorulari = List.from(soruHavuzu[no] ?? []);
    secilenBolumSorulari.shuffle();

    List<Map<String, dynamic>> oncekiBolumSorulari = [];
    for (int i = 1; i < no; i++) {
      oncekiBolumSorulari.addAll(soruHavuzu[i] ?? []);
    }
    oncekiBolumSorulari.shuffle();

    List<Map<String, dynamic>> harmanlanmisListe = [];
    int maxSoru = 20;

    for (int i = 0; i < maxSoru; i++) {
      if (oncekiBolumSorulari.isNotEmpty && Random().nextBool()) {
        harmanlanmisListe.add(oncekiBolumSorulari.removeAt(0));
      } else if (secilenBolumSorulari.isNotEmpty) {
        harmanlanmisListe.add(secilenBolumSorulari.removeAt(0));
      } else if (oncekiBolumSorulari.isNotEmpty) {
        harmanlanmisListe.add(oncekiBolumSorulari.removeAt(0));
      }
    }

    mevcutSorular = harmanlanmisListe;
    soruIndex = 0;
    soruHazirla();
  }

  void soruHazirla() {
    if (mevcutSorular.isEmpty) return;
    setState(() {
      secilenler.clear();
      kelime = "";
      parmak = null;
      carkHarfleri = mevcutSorular[soruIndex]['harfler'].split('')..shuffle();
    });
  }

  void ses(bool dogru) async {
    try {
      String dosya = dogru ? 'dogru.mp3' : 'yanlis.mp3';
      await _efektPlayer.play(UrlSource('assets/sounds/$dosya'));
    } catch (e) {
      debugPrint("Ses Efekti Hatası: $e");
    }
  }

  void _bolumBittiDiyalog() {
    _confettiController.play();
    bool sonBolumMu = widget.baslangicBolum == 6;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Column(
          children: [
            Icon(sonBolumMu ? Icons.military_tech : Icons.emoji_events, color: Colors.amber, size: 70),
            const SizedBox(height: 10),
            Text(sonBolumMu ? "EFSANEVİ BİTİŞ!" : "TEBRİKLER!", style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(
          sonBolumMu 
            ? "Tüm üniteleri tamamladın! Belgeni almaya hak kazandın." 
            : "Bölüm ${widget.baslangicBolum} sorularını bitirdin.\nSonraki bölüme geçebilirsin!",
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: sonBolumMu ? Colors.indigo : Colors.green,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            onPressed: () {
              Navigator.pop(context);
              if (sonBolumMu) {
                _basariBelgesiGoster();
              } else {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => OyunEkrani(baslangicBolum: widget.baslangicBolum + 1)),
                );
              }
            },
            child: Text(
              sonBolumMu ? "BAŞARI BELGESİNİ AL" : "SONRAKİ BÖLÜM",
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _basariBelgesiGoster() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.all(10),
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.amber, width: 10),
            boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 20)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.workspace_premium, size: 120, color: Colors.amber),
              const Text("BAŞARI BELGESİ", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.indigo)),
              const Divider(thickness: 2, color: Colors.amber),
              const SizedBox(height: 20),
              const Text("Tüm Türkçe görevlerini üstün başarıyla tamamlayan öğrencimize takdim edilmiştir.", textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
              const SizedBox(height: 20),
              Text("Toplam Skor: $puan", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                child: const Text("ANA MENÜYE DÖN"),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _bgmPlayer.dispose();
    _efektPlayer.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (mevcutSorular.isEmpty) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    var s = mevcutSorular[soruIndex];
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(title: Text("Bölüm ${widget.baslangicBolum} | Puan: $puan"), backgroundColor: Colors.deepPurple),
      body: Stack(
        children: [
          Column(
            children: [
              _kart(s['soru']),
              _izgara(s['cevap']),
              Expanded(child: Center(child: _cark())),
            ],
          ),
          Align(
            alignment: Alignment.topCenter, 
            child: ConfettiWidget(
              confettiController: _confettiController, 
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [Colors.orange, Colors.blue, Colors.pink, Colors.yellow],
            )
          ),
        ],
      ),
    );
  }

  Widget _kart(String m) => Container(margin: const EdgeInsets.all(20), padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)), child: Text(m, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)));

  Widget _izgara(String c) => Wrap(spacing: 5, children: List.generate(c.length, (i) => Container(width: 20, height: 35, decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.white, width: 2))), child: Center(child: Text(kelime.length > i ? kelime[i] : "", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))))));

  Widget _cark() {
    double r = 85; double sz = 240;
    return GestureDetector(
      onPanUpdate: (d) {
        setState(() {
          parmak = d.localPosition;
          for (var e in harfPozlari.entries) {
            if ((d.localPosition - e.value).distance < 25 && !secilenler.contains(e.key)) {
              secilenler.add(e.key); kelime += carkHarfleri[e.key];
            }
          }
        });
      },
      onPanEnd: (_) => _kontrol(),
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(size: Size(sz, sz), painter: Ressam(secilenler, harfPozlari, parmak)),
          ...List.generate(carkHarfleri.length, (i) {
            double a = (2 * pi / carkHarfleri.length) * i;
            Offset p = Offset(sz / 2 + r * cos(a), sz / 2 + r * sin(a));
            harfPozlari[i] = p;
            return Positioned(left: p.dx - 22, top: p.dy - 22, child: CircleAvatar(radius: 22, backgroundColor: secilenler.contains(i) ? Colors.orange : Colors.white, child: Text(carkHarfleri[i], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black))));
          }),
        ],
      ),
    );
  }

  void _kontrol() {
    if (kelime == mevcutSorular[soruIndex]['cevap']) {
      ses(true);
      puan += kelime.length * 10;
      _confettiController.play();
      
      if (soruIndex < mevcutSorular.length - 1) {
        Future.delayed(const Duration(milliseconds: 500), () {
          setState(() { soruIndex++; soruHazirla(); });
        });
      } else {
        _bolumBittiDiyalog();
      }
    } else {
      ses(false);
      soruHazirla();
    }
  }
}

class Ressam extends CustomPainter {
  final List<int> s; final Map<int, Offset> po; final Offset? p;
  Ressam(this.s, this.po, this.p);
  @override
  void paint(Canvas canvas, Size sz) {
    final pt = Paint()..color = Colors.orange..strokeWidth = 6..strokeCap = StrokeCap.round;
    for (int i = 0; i < s.length - 1; i++) {
      if (po[s[i]] != null && po[s[i+1]] != null) {
        canvas.drawLine(po[s[i]]!, po[s[i+1]]!, pt);
      }
    }
    if (s.isNotEmpty && p != null && po[s.last] != null) {
      canvas.drawLine(po[s.last]!, p!, pt);
    }
  }
  @override bool shouldRepaint(CustomPainter old) => true;
}