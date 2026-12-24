// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Range used to validate doubles and floats.
class const EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleDoubleRange({
  /// The inclusive maximum of the acceptable range.
  final pulumi.Input<double?>? max,

  /// The inclusive minimum of the acceptable range.
  final pulumi.Input<double?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeNumber),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeNumber),
    );
  }
}
