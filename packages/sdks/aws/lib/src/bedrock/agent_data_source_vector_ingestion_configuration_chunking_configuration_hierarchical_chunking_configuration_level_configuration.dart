// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceVectorIngestionConfigurationChunkingConfigurationHierarchicalChunkingConfigurationLevelConfiguration({
  /// Maximum number of tokens that a chunk can contain in this layer.
  required final pulumi.Input<int> maxTokens,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxTokens': maxTokens};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxTokens: pulumi.decodeInput(map['maxTokens'], pulumi.decodeInt),
    );
  }
}
