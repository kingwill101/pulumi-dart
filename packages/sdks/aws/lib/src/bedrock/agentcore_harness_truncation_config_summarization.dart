// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessTruncationConfigSummarization({
  /// Number of recent messages to preserve without summarization.
  required final pulumi.Input<int> preserveRecentMessages,

  /// Custom system prompt for the summarization model.
  required final pulumi.Input<String> summarizationSystemPrompt,

  /// Ratio of the conversation to summarize (0 to 1).
  required final pulumi.Input<double> summaryRatio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preserveRecentMessages': preserveRecentMessages,
      'summarizationSystemPrompt': summarizationSystemPrompt,
      'summaryRatio': summaryRatio,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preserveRecentMessages: pulumi.decodeInput(
        map['preserveRecentMessages'],
        pulumi.decodeInt,
      ),
      summarizationSystemPrompt: pulumi.decodeInput(
        map['summarizationSystemPrompt'],
        pulumi.decodeString,
      ),
      summaryRatio: pulumi.decodeInput(
        map['summaryRatio'],
        pulumi.decodeNumber,
      ),
    );
  }
}
