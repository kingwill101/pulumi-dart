// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An attribution method that approximates Shapley values for features that contribute to the label being predicted. A sampling strategy is used to approximate the value rather than considering all subsets of features.
class const GoogleCloudMlV1SampledShapleyAttributionResponse({
  /// The number of feature permutations to consider when approximating the Shapley values.
  required final pulumi.Input<int> numPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'numPaths': numPaths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numPaths: pulumi.decodeInput(map['numPaths'], pulumi.decodeInt),
    );
  }
}
