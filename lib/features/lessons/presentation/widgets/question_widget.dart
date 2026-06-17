import 'package:flutter/material.dart';
import 'package:notsmith/features/lessons/domain/entities/question.dart';
import 'package:notsmith/shared/animations/feedback_animations.dart';

class QuestionWidget extends StatefulWidget {
  final Question question;
  final void Function(String questionId, dynamic answer) onAnswered;

  const QuestionWidget({
    super.key,
    required this.question,
    required this.onAnswered,
  });

  @override
  State<QuestionWidget> createState() => _QuestionWidgetState();
}

class _QuestionWidgetState extends State<QuestionWidget> {
  int? _selectedOption;
  bool? _selectedTrueFalse;
  bool _answered = false;
  bool _isCorrect = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _answered
              ? (_isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB))
              : const Color(0xFF252525),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question header
          Row(
            children: [
              const Text('❓', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(
                'PREGUNTA',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[400],
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Prompt
          widget.question.when(
            multipleChoice: (id, prompt, options, correctIndex, explCorrect, explIncorrect) =>
                _buildMultipleChoice(id, prompt, options, correctIndex, explCorrect, explIncorrect),
            trueFalse: (id, prompt, correctAnswer, explCorrect, explIncorrect) =>
                _buildTrueFalse(id, prompt, correctAnswer, explCorrect, explIncorrect),
          ),
        ],
      ),
    );
  }

  Widget _buildMultipleChoice(
    String id, String prompt, List<String> options, int correctIndex,
    String? explCorrect, String? explIncorrect,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(prompt, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F5))),
        const SizedBox(height: 16),
        ...options.asMap().entries.map((entry) {
          final index = entry.key;
          final option = entry.value;
          final isSelected = _selectedOption == index;
          final isCorrectOption = index == correctIndex;

          Color? borderColor;
          Color? bgColor;
          if (_answered && isSelected) {
            borderColor = _isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB);
            bgColor = (_isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB)).withOpacity(0.1);
          } else if (_answered && isCorrectOption) {
            borderColor = const Color(0xFF41E185);
            bgColor = const Color(0xFF41E185).withOpacity(0.1);
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: InkWell(
              onTap: _answered ? null : () => _answerMultipleChoice(index, correctIndex, explCorrect, explIncorrect),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: bgColor ?? const Color(0xFF252525),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: borderColor ?? const Color(0xFF252525)),
                ),
                child: Row(
                  children: [
                    Icon(
                      isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                      color: borderColor ?? const Color(0xFF9E9E9E),
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(option, style: const TextStyle(fontSize: 14, color: Color(0xFFF5F5F5))),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        if (_answered) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (_isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB)).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  _isCorrect ? Icons.check_circle : Icons.cancel,
                  color: _isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _isCorrect
                        ? (explCorrect ?? '¡Correcto!')
                        : (explIncorrect ?? 'Incorrecto. Intenta de nuevo.'),
                    style: TextStyle(
                      fontSize: 14,
                      color: _isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTrueFalse(
    String id, String prompt, bool correctAnswer,
    String? explCorrect, String? explIncorrect,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(prompt, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F5))),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildTrueFalseButton('Verdadero', true, correctAnswer, explCorrect, explIncorrect),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTrueFalseButton('Falso', false, correctAnswer, explCorrect, explIncorrect),
            ),
          ],
        ),
        if (_answered) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (_isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB)).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  _isCorrect ? Icons.check_circle : Icons.cancel,
                  color: _isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _isCorrect
                        ? (explCorrect ?? '¡Correcto!')
                        : (explIncorrect ?? 'Incorrecto. Intenta de nuevo.'),
                    style: TextStyle(
                      fontSize: 14,
                      color: _isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTrueFalseButton(String label, bool value, bool correctAnswer, String? explCorrect, String? explIncorrect) {
    final isSelected = _selectedTrueFalse == value;
    final isCorrectValue = value == correctAnswer;

    Color? borderColor;
    Color? bgColor;
    if (_answered && isSelected) {
      borderColor = _isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB);
      bgColor = (_isCorrect ? const Color(0xFF41E185) : const Color(0xFFFFB4AB)).withOpacity(0.2);
    } else if (_answered && isCorrectValue) {
      borderColor = const Color(0xFF41E185);
      bgColor = const Color(0xFF41E185).withOpacity(0.1);
    }

    return InkWell(
      onTap: _answered ? null : () => _answerTrueFalse(value, correctAnswer, explCorrect, explIncorrect),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: bgColor ?? const Color(0xFF252525),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor ?? const Color(0xFF252525)),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: borderColor ?? const Color(0xFFF5F5F5),
            ),
          ),
        ),
      ),
    );
  }

  void _answerMultipleChoice(int selected, int correctIndex, String? explCorrect, String? explIncorrect) {
    setState(() {
      _selectedOption = selected;
      _answered = true;
      _isCorrect = selected == correctIndex;
    });
    widget.onAnswered(widget.question.when(
      multipleChoice: (id, _, __, ___, ____, _____) => id,
      trueFalse: (id, _, __, ___, ____) => id,
    ), selected);
  }

  void _answerTrueFalse(bool selected, bool correctAnswer, String? explCorrect, String? explIncorrect) {
    setState(() {
      _selectedTrueFalse = selected;
      _answered = true;
      _isCorrect = selected == correctAnswer;
    });
    widget.onAnswered(widget.question.when(
      multipleChoice: (id, _, __, ___, ____, _____) => id,
      trueFalse: (id, _, __, ___, ____) => id,
    ), selected);
  }
}
