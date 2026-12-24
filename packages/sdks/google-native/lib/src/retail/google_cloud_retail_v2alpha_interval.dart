// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A floating point interval.
class const GoogleCloudRetailV2alphaInterval({
  /// Exclusive upper bound.
  final pulumi.Input<double?>? exclusiveMaximum,

  /// Exclusive lower bound.
  final pulumi.Input<double?>? exclusiveMinimum,

  /// Inclusive upper bound.
  final pulumi.Input<double?>? maximum,

  /// Inclusive lower bound.
  final pulumi.Input<double?>? minimum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusiveMaximum': ?exclusiveMaximum,
      'exclusiveMinimum': ?exclusiveMinimum,
      'maximum': ?maximum,
      'minimum': ?minimum,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusiveMaximum: pulumi.decodeOptionalInput(
        map['exclusiveMaximum'],
        pulumi.decodeNumber,
      ),
      exclusiveMinimum: pulumi.decodeOptionalInput(
        map['exclusiveMinimum'],
        pulumi.decodeNumber,
      ),
      maximum: pulumi.decodeOptionalInput(map['maximum'], pulumi.decodeNumber),
      minimum: pulumi.decodeOptionalInput(map['minimum'], pulumi.decodeNumber),
    );
  }
}
