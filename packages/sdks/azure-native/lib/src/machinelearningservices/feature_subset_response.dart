// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureSubsetResponse({
  /// [Required] The list of features to include.
  required final pulumi.Input<List<String>> features,

  /// Expected value is 'FeatureSubset'.
  required final pulumi.Input<String> filterType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'features': features, 'filterType': filterType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      features: pulumi.decodeInput(
        map['features'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterType: pulumi.decodeInput(map['filterType'], pulumi.decodeString),
    );
  }
}
