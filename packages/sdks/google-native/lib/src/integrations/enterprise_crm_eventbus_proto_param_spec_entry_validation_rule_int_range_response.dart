// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Range used to validate longs and ints.
class const EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleIntRangeResponse({
  /// The inclusive maximum of the acceptable range.
  required final pulumi.Input<String> max,

  /// The inclusive minimum of the acceptable range.
  required final pulumi.Input<String> min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': max, 'min': min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeInput(map['max'], pulumi.decodeString),
      min: pulumi.decodeInput(map['min'], pulumi.decodeString),
    );
  }
}
