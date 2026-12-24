// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Safety Attribute categories and their associated confidence scores.
class const GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySafetyAttributesResponse({
  /// The display names of Safety Attribute categories associated with the generated content. Order matches the Scores.
  required final pulumi.Input<List<String>> categories,

  /// The confidence scores of the each category, higher value means higher confidence. Order matches the Categories.
  required final pulumi.Input<List<double>> scores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'categories': categories, 'scores': scores};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scores: pulumi.decodeInput(
        map['scores'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}
