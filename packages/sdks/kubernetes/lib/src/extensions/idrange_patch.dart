// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IDRange provides a min/max of an allowed range of IDs. Deprecated: use IDRange from policy API Group instead.
class const IDRangePatch({
  /// max is the end of the range, inclusive.
  final pulumi.Input<int?>? max,

  /// min is the start of the range, inclusive.
  final pulumi.Input<int?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
    );
  }
}
