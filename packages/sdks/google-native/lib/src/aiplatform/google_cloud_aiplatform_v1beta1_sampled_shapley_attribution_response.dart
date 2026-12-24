// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An attribution method that approximates Shapley values for features that contribute to the label being predicted. A sampling strategy is used to approximate the value rather than considering all subsets of features.
class const GoogleCloudAiplatformV1beta1SampledShapleyAttributionResponse({
  /// The number of feature permutations to consider when approximating the Shapley values. Valid range of its value is [1, 50], inclusively.
  required final pulumi.Input<int> pathCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pathCount': pathCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pathCount: pulumi.decodeInput(map['pathCount'], pulumi.decodeInt),
    );
  }
}
