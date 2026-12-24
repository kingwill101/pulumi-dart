// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceVectorIngestionConfigurationChunkingConfigurationFixedSizeChunkingConfiguration({
  /// Maximum number of tokens to include in a chunk.
  required final pulumi.Input<int> maxTokens,

  /// Percentage of overlap between adjacent chunks of a data source.
  required final pulumi.Input<int> overlapPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxTokens': maxTokens,
      'overlapPercentage': overlapPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxTokens: pulumi.decodeInput(map['maxTokens'], pulumi.decodeInt),
      overlapPercentage: pulumi.decodeInput(
        map['overlapPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
