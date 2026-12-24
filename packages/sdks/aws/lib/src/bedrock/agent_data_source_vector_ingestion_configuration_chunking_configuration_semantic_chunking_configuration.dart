// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceVectorIngestionConfigurationChunkingConfigurationSemanticChunkingConfiguration({
  /// Dissimilarity threshold for splitting chunks.
  required final pulumi.Input<int> breakpointPercentileThreshold,

  /// Buffer size.
  required final pulumi.Input<int> bufferSize,

  /// Maximum number of tokens a chunk can contain.
  required final pulumi.Input<int> maxToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'breakpointPercentileThreshold': breakpointPercentileThreshold,
      'bufferSize': bufferSize,
      'maxToken': maxToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      breakpointPercentileThreshold: pulumi.decodeInput(
        map['breakpointPercentileThreshold'],
        pulumi.decodeInt,
      ),
      bufferSize: pulumi.decodeInput(map['bufferSize'], pulumi.decodeInt),
      maxToken: pulumi.decodeInput(map['maxToken'], pulumi.decodeInt),
    );
  }
}
