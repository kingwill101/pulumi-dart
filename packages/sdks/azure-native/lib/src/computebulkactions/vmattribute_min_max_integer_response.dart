// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// While retrieving VMSizes from CRS, Min = 0 (uint.MinValue) if not specified, Max = 4294967295 (uint.MaxValue) if not specified. This allows to filter VMAttributes on all available VMSizes.
class const VMAttributeMinMaxIntegerResponse({
  /// Max VMSize from CRS, Max = 4294967295 (uint.MaxValue) if not specified.
  final pulumi.Input<int?>? max,

  /// Min VMSize from CRS, Min = 0 (uint.MinValue) if not specified.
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
