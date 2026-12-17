import 'package:flutter_test/flutter_test.dart';
import 'package:lexi_exam/data/exam_words_dataset.dart';
import 'package:lexi_exam/models/exam_type.dart';

void main() {
  test('ExamWordsDataset returns high-frequency words for YDS and YDT', () {
    final ydsWords = ExamWordsDataset.forExam(ExamType.yds);
    final ydtWords = ExamWordsDataset.forExam(ExamType.ydt);

    expect(ydsWords, isNotEmpty);
    expect(ydtWords, isNotEmpty);
    expect(
      ydsWords.first.frequencyScore >= ydsWords.last.frequencyScore,
      isTrue,
    );
  });
}
