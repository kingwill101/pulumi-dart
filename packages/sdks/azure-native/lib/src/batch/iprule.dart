// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iprule_action.dart';

/// Rule to filter client IP address.
class const IPRule({
  /// Action when client IP address is matched.
  required final pulumi.Input<IPRuleAction> action,

  /// IPv4 address, or IPv4 address range in CIDR format.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': pulumi.Input.mapInputValue<IPRuleAction, String>(
        action,
        (value) => value.wireValue,
      ),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumInput(map['action'], IPRuleAction.fromValue),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
