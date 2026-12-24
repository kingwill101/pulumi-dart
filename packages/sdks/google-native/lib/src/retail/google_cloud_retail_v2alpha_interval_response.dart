// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A floating point interval.
class const GoogleCloudRetailV2alphaIntervalResponse({
  /// Exclusive upper bound.
  required final pulumi.Input<double> exclusiveMaximum,

  /// Exclusive lower bound.
  required final pulumi.Input<double> exclusiveMinimum,

  /// Inclusive upper bound.
  required final pulumi.Input<double> maximum,

  /// Inclusive lower bound.
  required final pulumi.Input<double> minimum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusiveMaximum': exclusiveMaximum,
      'exclusiveMinimum': exclusiveMinimum,
      'maximum': maximum,
      'minimum': minimum,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusiveMaximum: pulumi.decodeInput(
        map['exclusiveMaximum'],
        pulumi.decodeNumber,
      ),
      exclusiveMinimum: pulumi.decodeInput(
        map['exclusiveMinimum'],
        pulumi.decodeNumber,
      ),
      maximum: pulumi.decodeInput(map['maximum'], pulumi.decodeNumber),
      minimum: pulumi.decodeInput(map['minimum'], pulumi.decodeNumber),
    );
  }
}
