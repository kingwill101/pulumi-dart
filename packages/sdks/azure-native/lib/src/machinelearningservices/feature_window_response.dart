// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the feature window
class const FeatureWindowResponse({
  /// Specifies the feature window end time
  final pulumi.Input<String?>? featureWindowEnd,

  /// Specifies the feature window start time
  final pulumi.Input<String?>? featureWindowStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureWindowEnd': ?featureWindowEnd,
      'featureWindowStart': ?featureWindowStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureWindowEnd: pulumi.decodeOptionalInput(
        map['featureWindowEnd'],
        pulumi.decodeString,
      ),
      featureWindowStart: pulumi.decodeOptionalInput(
        map['featureWindowStart'],
        pulumi.decodeString,
      ),
    );
  }
}
