// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileHumanAgentAssistantConfigMessageAnalysisConfig({
  /// Enable entity extraction in conversation messages on agent assist stage.
  final pulumi.Input<bool?>? enableEntityExtraction,

  /// Enable sentiment analysis in conversation messages on agent assist stage. Sentiment analysis inspects user input and identifies the prevailing subjective opinion, especially to determine a user's attitude as positive, negative, or neutral.
  final pulumi.Input<bool?>? enableSentimentAnalysis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableEntityExtraction': ?enableEntityExtraction,
      'enableSentimentAnalysis': ?enableSentimentAnalysis,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableEntityExtraction: pulumi.decodeOptionalInput(
        map['enableEntityExtraction'],
        pulumi.decodeBool,
      ),
      enableSentimentAnalysis: pulumi.decodeOptionalInput(
        map['enableSentimentAnalysis'],
        pulumi.decodeBool,
      ),
    );
  }
}
