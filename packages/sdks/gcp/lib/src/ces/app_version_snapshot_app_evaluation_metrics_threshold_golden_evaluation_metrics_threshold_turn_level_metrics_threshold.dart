// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdTurnLevelMetricsThreshold({
  /// (Output)
  /// The success threshold for overall tool invocation correctness. Must be
  /// a float between 0 and 1. Default is 1.0.
  final pulumi.Input<double?>? overallToolInvocationCorrectnessThreshold,

  /// (Output)
  /// The semantic similarity channel to use for evaluation.
  /// Possible values:
  /// SEMANTIC_SIMILARITY_CHANNEL_UNSPECIFIED
  /// TEXT
  /// AUDIO
  final pulumi.Input<String?>? semanticSimilarityChannel,

  /// (Output)
  /// The success threshold for semantic similarity. Must be an integer
  /// between 0 and 4. Default is &gt;= 3.
  final pulumi.Input<int?>? semanticSimilaritySuccessThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'overallToolInvocationCorrectnessThreshold':
          ?overallToolInvocationCorrectnessThreshold,
      'semanticSimilarityChannel': ?semanticSimilarityChannel,
      'semanticSimilaritySuccessThreshold': ?semanticSimilaritySuccessThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      overallToolInvocationCorrectnessThreshold: pulumi.decodeOptionalInput(
        map['overallToolInvocationCorrectnessThreshold'],
        pulumi.decodeNumber,
      ),
      semanticSimilarityChannel: pulumi.decodeOptionalInput(
        map['semanticSimilarityChannel'],
        pulumi.decodeString,
      ),
      semanticSimilaritySuccessThreshold: pulumi.decodeOptionalInput(
        map['semanticSimilaritySuccessThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
