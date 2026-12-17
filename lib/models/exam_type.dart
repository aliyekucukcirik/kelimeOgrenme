import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

enum ExamType {
  ydt,
  yokdilFen,
  yokdilSaglik,
  yokdilSosyal,
  yds,
}

extension ExamTypeExtension on ExamType {
  String get shortName {
    switch (this) {
      case ExamType.ydt:
        return 'YDT';
      case ExamType.yokdilFen:
        return 'YÖKDİL Fen';
      case ExamType.yokdilSaglik:
        return 'YÖKDİL Sağlık';
      case ExamType.yokdilSosyal:
        return 'YÖKDİL Sosyal';
      case ExamType.yds:
        return 'YDS';
    }
  }

  String get fullName {
    switch (this) {
      case ExamType.ydt:
        return 'Yabancı Dil Testi (YKS-YDT)';
      case ExamType.yokdilFen:
        return 'YÖKDİL - Fen Bilimleri';
      case ExamType.yokdilSaglik:
        return 'YÖKDİL - Sağlık Bilimleri';
      case ExamType.yokdilSosyal:
        return 'YÖKDİL - Sosyal Bilimler';
      case ExamType.yds:
        return 'Yabancı Dil Bilgisi Seviye Tespit Sınavı';
    }
  }

  String get description {
    switch (this) {
      case ExamType.ydt:
        return '80 soru • Lise/Üniversite odaklı kelime, phrasal verb ve bağlaçlar';
      case ExamType.yokdilFen:
        return '80 soru • Mühendislik, doğa bilimleri ve teknik akademik terminoloji';
      case ExamType.yokdilSaglik:
        return '80 soru • Tıp, biyoloji, klinik ve sağlık bilimleri kelimeleri';
      case ExamType.yokdilSosyal:
        return '80 soru • Tarih, sosyoloji, psikoloji, edebiyat ve beşeri bilimler';
      case ExamType.yds:
        return '80 soru • Üst düzey akademik C1/C2 kelime, cloze test ve çeviri';
    }
  }

  String get targetLevel {
    switch (this) {
      case ExamType.ydt:
        return 'B1 – C1';
      case ExamType.yokdilFen:
      case ExamType.yokdilSaglik:
      case ExamType.yokdilSosyal:
        return 'B2 – C1';
      case ExamType.yds:
        return 'C1 – C2';
    }
  }

  Color get color {
    switch (this) {
      case ExamType.ydt:
        return AppColors.ydtColor;
      case ExamType.yokdilFen:
      case ExamType.yokdilSaglik:
      case ExamType.yokdilSosyal:
        return AppColors.yokdilColor;
      case ExamType.yds:
        return AppColors.ydsColor;
    }
  }

  IconData get icon {
    switch (this) {
      case ExamType.ydt:
        return Icons.school_rounded;
      case ExamType.yokdilFen:
        return Icons.science_rounded;
      case ExamType.yokdilSaglik:
        return Icons.medical_services_rounded;
      case ExamType.yokdilSosyal:
        return Icons.public_rounded;
      case ExamType.yds:
        return Icons.workspace_premium_rounded;
    }
  }

  bool get isYokdil =>
      this == ExamType.yokdilFen ||
      this == ExamType.yokdilSaglik ||
      this == ExamType.yokdilSosyal;
}
