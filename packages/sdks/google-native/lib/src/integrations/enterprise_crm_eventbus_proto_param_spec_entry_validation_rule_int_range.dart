// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Range used to validate longs and ints.
class const EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleIntRange({
  /// The inclusive maximum of the acceptable range.
  final pulumi.Input<String?>? max,

  /// The inclusive minimum of the acceptable range.
  final pulumi.Input<String?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeString),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeString),
    );
  }
}
