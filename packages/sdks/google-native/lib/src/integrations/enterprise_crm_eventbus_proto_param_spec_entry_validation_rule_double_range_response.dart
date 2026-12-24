// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Range used to validate doubles and floats.
class const EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleDoubleRangeResponse({
  /// The inclusive maximum of the acceptable range.
  required final pulumi.Input<double> max,

  /// The inclusive minimum of the acceptable range.
  required final pulumi.Input<double> min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': max, 'min': min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeInput(map['max'], pulumi.decodeNumber),
      min: pulumi.decodeInput(map['min'], pulumi.decodeNumber),
    );
  }
}
