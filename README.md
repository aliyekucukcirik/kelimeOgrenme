# LexiExam — YDT • YÖKDİL • YDS Akıllı Kelime Öğrenme Uygulaması

Yabancı dil sınavlarına (YDT, YÖKDİL Fen/Sağlık/Sosyal, YDS) hazırlanan adaylar için **canlı sözlük API'leri**, **modern UI/UX** ve **çok modlu hafıza teknikleri** bir arada sunulmuştur.

## Özellikler
1. **Kullanıcı Girişi & Hedef Sınav Seçimi**: YDT, YÖKDİL (Fen, Sağlık, Sosyal) ve YDS seçimine göre dinamik kelime ve zorluk filtreleme.
2. **Canlı API Entegrasyonu (`ApiService`)**:
   - `Free Dictionary API` (`api.dictionaryapi.dev`) ile gerçek fonetik, tanım ve sesli telaffuz MP3 desteği.
   - `Datamuse API` (`api.datamuse.com`) ile canlı eş anlamlı kelime genişletme.
   - Çevrimdışı durumda yerel yüksek frekanslı akademik veri setiyle kesintisiz çalışma.
3. **En Çok Çıkan Kelimeler (3D Flip Kartlar)**: Sınav frekans yüzdesi, tür filtresi (Fiil, İsim, Sıfat, Zarf, Phrasal Verb, Bağlaç), favorileme ve canlı API detay getirme.
4. **Eş · Zıt · Yakın Anlam Matrisi & Eşleştirme Oyunu**: Yakın anlamlı kelimeler arasındaki ince nüans farkları + etkileşimli eşleştirme oyunu.
5. **Çıkmış Sorular (Tarihsel & Karmaşık Mod)**: Yıllara göre (2018–2025) kronolojik takip veya B2/C1/C2 karmaşık karıştırma modu.
6. **Cümle İçi Bağlam (Cloze Test)**: Boşluk doldurma, anında kontrol ve Türkçe çeviri.
7. **Animasyonlu Sahne & Ritmik Ses Stüdyosu**: 3 aşamalı animasyonlu görsel hikaye kartları + ritmik şarkı/tekerleme sesli tekrarı (`flutter_tts` & `audioplayers`).
8. **Akıllı Kelime Havuzu (Unutulanlar & Hata Bankası)**: Quizlerde yanlış yapılan veya "Zor" işaretlenen kelimeleri otomatik toplar; üst üste 3 kez doğru bilinince havuzdan mezun eder.
9. **Bağlaçlar, Phrasal Verbs & Kök/Ek Analizi**: Sınavda bilinmeyen kelimeleri kökünden tahmin etme rehberi.

## Kurulum
```bash
flutter create .
flutter pub get
flutter run
```
> Not: `flutter create .` komutu mevcut `lib/` ve `pubspec.yaml` dosyalarını koruyarak eksik platform (Android/iOS) derleme dosyalarını otomatik tamamlar.
