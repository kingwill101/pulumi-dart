// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_value_type_response.dart';

/// Condition that uses `operator` to evaluate the key against the value.
class const EnterpriseCrmEventbusProtoConditionResponse({
  /// Key that's evaluated against the `value`. Please note the data type of the runtime value associated with the key should match the data type of `value`, else an IllegalArgumentException is thrown.
  required final pulumi.Input<String> eventPropertyKey,

  /// Operator used to evaluate the condition. Please note that an operator with an inappropriate key/value operand will result in IllegalArgumentException, e.g. CONTAINS with boolean key/value pair.
  required final pulumi.Input<String> operator,

  /// Value that's checked for the key.
  required final pulumi.Input<EnterpriseCrmEventbusProtoValueTypeResponse>
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventPropertyKey': eventPropertyKey,
      'operator': operator,
      'value':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoValueTypeResponse,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventPropertyKey: pulumi.decodeInput(
        map['eventPropertyKey'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        EnterpriseCrmEventbusProtoValueTypeResponse.fromMap,
      ),
    );
  }
}
