// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssessmentRuleSampleRule({
  /// To specify the filter for the conversions that should apply this sample
  /// rule. An empty filter means this sample rule applies to all conversations.
  final pulumi.Input<String?>? conversationFilter,

  /// Group by dimension to sample the conversation. If no dimension is
  /// provided, the sampling will be applied to the project level.
  /// Current supported dimensions is 'quality_metadata.agent_info.agent_id'.
  final pulumi.Input<String?>? dimension,

  /// Percentage of conversations that we should sample  based on the dimension
  /// between [0, 100].
  final pulumi.Input<double?>? samplePercentage,

  /// Number of the conversations that we should sample based on the dimension.
  final pulumi.Input<int?>? sampleRow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationFilter': ?conversationFilter,
      'dimension': ?dimension,
      'samplePercentage': ?samplePercentage,
      'sampleRow': ?sampleRow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationFilter: pulumi.decodeOptionalInput(
        map['conversationFilter'],
        pulumi.decodeString,
      ),
      dimension: pulumi.decodeOptionalInput(
        map['dimension'],
        pulumi.decodeString,
      ),
      samplePercentage: pulumi.decodeOptionalInput(
        map['samplePercentage'],
        pulumi.decodeNumber,
      ),
      sampleRow: pulumi.decodeOptionalInput(map['sampleRow'], pulumi.decodeInt),
    );
  }
}
