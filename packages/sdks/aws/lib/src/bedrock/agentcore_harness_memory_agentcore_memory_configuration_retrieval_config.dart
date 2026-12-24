// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessMemoryAgentcoreMemoryConfigurationRetrievalConfig({
  /// Namespace path template for retrieval settings.
  required final pulumi.Input<String> mapBlockKey,

  /// Relevance score threshold. Valid value is between `0` and `1`.
  final pulumi.Input<double?>? relevanceScore,

  /// ID of the memory strategy.
  final pulumi.Input<String?>? strategyId,

  /// Number of top results to retrieve.
  final pulumi.Input<int?>? topK,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mapBlockKey': mapBlockKey,
      'relevanceScore': ?relevanceScore,
      'strategyId': ?strategyId,
      'topK': ?topK,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mapBlockKey: pulumi.decodeInput(map['mapBlockKey'], pulumi.decodeString),
      relevanceScore: pulumi.decodeOptionalInput(
        map['relevanceScore'],
        pulumi.decodeNumber,
      ),
      strategyId: pulumi.decodeOptionalInput(
        map['strategyId'],
        pulumi.decodeString,
      ),
      topK: pulumi.decodeOptionalInput(map['topK'], pulumi.decodeInt),
    );
  }
}
