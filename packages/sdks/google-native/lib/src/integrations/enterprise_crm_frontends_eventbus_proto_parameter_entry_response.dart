// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_frontends_eventbus_proto_parameter_value_type_response.dart';

/// Key-value pair of EventBus parameters.
class const EnterpriseCrmFrontendsEventbusProtoParameterEntryResponse({
  /// Explicitly getting the type of the parameter.
  required final pulumi.Input<String> dataType,

  /// Key is used to retrieve the corresponding parameter value. This should be unique for a given fired event. These parameters must be predefined in the workflow definition.
  required final pulumi.Input<String> key,

  /// Values for the defined keys. Each value can either be string, int, double or any proto message.
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoParameterValueTypeResponse
  >
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'key': key,
      'value':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoParameterValueTypeResponse,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        EnterpriseCrmFrontendsEventbusProtoParameterValueTypeResponse.fromMap,
      ),
    );
  }
}
