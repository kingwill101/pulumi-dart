// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexDenseScann({
  /// Feature norm type for the ScaNN index.
  /// Possible values are: `FEATURE_NORM_TYPE_UNSPECIFIED`, `NONE`, `UNIT_L2_NORM`.
  final pulumi.Input<String?>? featureNormType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'featureNormType': ?featureNormType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureNormType: pulumi.decodeOptionalInput(
        map['featureNormType'],
        pulumi.decodeString,
      ),
    );
  }
}
