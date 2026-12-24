// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The capacity.
class const SkuSettingCapacityResponse({
  /// The default.
  final pulumi.Input<int?>? default_,

  /// The maximum.
  final pulumi.Input<int?>? maximum,

  /// The minimum.
  required final pulumi.Input<int> minimum,

  /// The scale type.
  final pulumi.Input<String?>? scaleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'maximum': ?maximum,
      'minimum': minimum,
      'scaleType': ?scaleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeInt),
      maximum: pulumi.decodeOptionalInput(map['maximum'], pulumi.decodeInt),
      minimum: pulumi.decodeInput(map['minimum'], pulumi.decodeInt),
      scaleType: pulumi.decodeOptionalInput(
        map['scaleType'],
        pulumi.decodeString,
      ),
    );
  }
}
