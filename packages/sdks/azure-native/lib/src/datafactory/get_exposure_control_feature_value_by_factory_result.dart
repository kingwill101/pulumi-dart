// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getExposureControlFeatureValueByFactory.
class const GetExposureControlFeatureValueByFactoryResult({
  /// The feature name.
  final String? featureName,

  /// The feature value.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'featureName': ?featureName, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeOptional(
        map['featureName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
