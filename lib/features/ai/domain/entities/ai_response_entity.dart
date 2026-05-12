import 'package:equatable/equatable.dart';

class AiResponseEntity extends Equatable {
  final String content;
  final String model;
  final int promptTokens;
  final int completionTokens;
  final int totalTokens;

  const AiResponseEntity({
    required this.content,
    required this.model,
    this.promptTokens = 0,
    this.completionTokens = 0,
    this.totalTokens = 0,
  });

  @override
  List<Object?> get props =>
      [content, model, promptTokens, completionTokens, totalTokens];
}
