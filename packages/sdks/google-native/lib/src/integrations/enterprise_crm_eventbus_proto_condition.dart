// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_condition_operator.dart';
import 'enterprise_crm_eventbus_proto_value_type.dart';

/// Condition that uses `operator` to evaluate the key against the value.
class const EnterpriseCrmEventbusProtoCondition({
  /// Key that's evaluated against the `value`. Please note the data type of the runtime value associated with the key should match the data type of `value`, else an IllegalArgumentException is thrown.
  final pulumi.Input<String?>? eventPropertyKey,

  /// Operator used to evaluate the condition. Please note that an operator with an inappropriate key/value operand will result in IllegalArgumentException, e.g. CONTAINS with boolean key/value pair.
  final pulumi.Input<EnterpriseCrmEventbusProtoConditionOperator?>? operator,

  /// Value that's checked for the key.
  final pulumi.Input<EnterpriseCrmEventbusProtoValueType?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventPropertyKey': ?eventPropertyKey,
      'operator':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoConditionOperator,
            String
          >(operator, (value) => value.wireValue),
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoValueType,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventPropertyKey: pulumi.decodeOptionalInput(
        map['eventPropertyKey'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeEnumOptionalInput(
        map['operator'],
        EnterpriseCrmEventbusProtoConditionOperator.fromValue,
      ),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        EnterpriseCrmEventbusProtoValueType.fromMap,
      ),
    );
  }
}
