// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_frontends_eventbus_proto_boolean_parameter_array_response.dart';
import 'enterprise_crm_frontends_eventbus_proto_double_parameter_array_response.dart';
import 'enterprise_crm_frontends_eventbus_proto_int_parameter_array_response.dart';
import 'enterprise_crm_frontends_eventbus_proto_proto_parameter_array_response.dart';
import 'enterprise_crm_frontends_eventbus_proto_serialized_object_parameter_response.dart';
import 'enterprise_crm_frontends_eventbus_proto_string_parameter_array_response.dart';

/// To support various types of parameter values. Next available id: 14
class const EnterpriseCrmFrontendsEventbusProtoParameterValueTypeResponse({
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoBooleanParameterArrayResponse
  >
  booleanArray,
  required final pulumi.Input<bool> booleanValue,
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoDoubleParameterArrayResponse
  >
  doubleArray,
  required final pulumi.Input<double> doubleValue,
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoIntParameterArrayResponse
  >
  intArray,
  required final pulumi.Input<String> intValue,
  required final pulumi.Input<String> jsonValue,
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoProtoParameterArrayResponse
  >
  protoArray,
  required final pulumi.Input<Map<String, String>> protoValue,
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoSerializedObjectParameterResponse
  >
  serializedObjectValue,
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoStringParameterArrayResponse
  >
  stringArray,
  required final pulumi.Input<String> stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoBooleanParameterArrayResponse,
            Map<String, dynamic>
          >(booleanArray, (value) => value.toMap()),
      'booleanValue': booleanValue,
      'doubleArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoDoubleParameterArrayResponse,
            Map<String, dynamic>
          >(doubleArray, (value) => value.toMap()),
      'doubleValue': doubleValue,
      'intArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoIntParameterArrayResponse,
            Map<String, dynamic>
          >(intArray, (value) => value.toMap()),
      'intValue': intValue,
      'jsonValue': jsonValue,
      'protoArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoProtoParameterArrayResponse,
            Map<String, dynamic>
          >(protoArray, (value) => value.toMap()),
      'protoValue': protoValue,
      'serializedObjectValue':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoSerializedObjectParameterResponse,
            Map<String, dynamic>
          >(serializedObjectValue, (value) => value.toMap()),
      'stringArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoStringParameterArrayResponse,
            Map<String, dynamic>
          >(stringArray, (value) => value.toMap()),
      'stringValue': stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanArray: pulumi.decodeObjectInput(
        map['booleanArray'],
        EnterpriseCrmFrontendsEventbusProtoBooleanParameterArrayResponse
            .fromMap,
      ),
      booleanValue: pulumi.decodeInput(map['booleanValue'], pulumi.decodeBool),
      doubleArray: pulumi.decodeObjectInput(
        map['doubleArray'],
        EnterpriseCrmFrontendsEventbusProtoDoubleParameterArrayResponse.fromMap,
      ),
      doubleValue: pulumi.decodeInput(map['doubleValue'], pulumi.decodeNumber),
      intArray: pulumi.decodeObjectInput(
        map['intArray'],
        EnterpriseCrmFrontendsEventbusProtoIntParameterArrayResponse.fromMap,
      ),
      intValue: pulumi.decodeInput(map['intValue'], pulumi.decodeString),
      jsonValue: pulumi.decodeInput(map['jsonValue'], pulumi.decodeString),
      protoArray: pulumi.decodeObjectInput(
        map['protoArray'],
        EnterpriseCrmFrontendsEventbusProtoProtoParameterArrayResponse.fromMap,
      ),
      protoValue: pulumi.decodeInput(
        map['protoValue'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serializedObjectValue: pulumi.decodeObjectInput(
        map['serializedObjectValue'],
        EnterpriseCrmFrontendsEventbusProtoSerializedObjectParameterResponse
            .fromMap,
      ),
      stringArray: pulumi.decodeObjectInput(
        map['stringArray'],
        EnterpriseCrmFrontendsEventbusProtoStringParameterArrayResponse.fromMap,
      ),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
    );
  }
}
