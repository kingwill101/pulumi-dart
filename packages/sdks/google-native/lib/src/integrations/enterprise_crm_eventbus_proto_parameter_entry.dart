// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_parameter_value_type.dart';

/// Key-value pair of EventBus parameters.
class const EnterpriseCrmEventbusProtoParameterEntry({
  /// Key is used to retrieve the corresponding parameter value. This should be unique for a given fired event. These parameters must be predefined in the integration definition.
  final pulumi.Input<String?>? key,

  /// Values for the defined keys. Each value can either be string, int, double or any proto message.
  final pulumi.Input<EnterpriseCrmEventbusProtoParameterValueType?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoParameterValueType,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        EnterpriseCrmEventbusProtoParameterValueType.fromMap,
      ),
    );
  }
}
