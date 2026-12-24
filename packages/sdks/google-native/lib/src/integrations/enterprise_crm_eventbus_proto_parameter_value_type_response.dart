// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_boolean_parameter_array_response.dart';
import 'enterprise_crm_eventbus_proto_double_parameter_array_response.dart';
import 'enterprise_crm_eventbus_proto_int_parameter_array_response.dart';
import 'enterprise_crm_eventbus_proto_proto_parameter_array_response.dart';
import 'enterprise_crm_eventbus_proto_serialized_object_parameter_response.dart';
import 'enterprise_crm_eventbus_proto_string_parameter_array_response.dart';

/// LINT.IfChange To support various types of parameter values. Next available id: 14
class const EnterpriseCrmEventbusProtoParameterValueTypeResponse({
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoBooleanParameterArrayResponse
  >
  booleanArray,
  required final pulumi.Input<bool> booleanValue,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoDoubleParameterArrayResponse
  >
  doubleArray,
  required final pulumi.Input<double> doubleValue,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoIntParameterArrayResponse
  >
  intArray,
  required final pulumi.Input<String> intValue,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoProtoParameterArrayResponse
  >
  protoArray,
  required final pulumi.Input<Map<String, String>> protoValue,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoSerializedObjectParameterResponse
  >
  serializedObjectValue,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoStringParameterArrayResponse
  >
  stringArray,
  required final pulumi.Input<String> stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoBooleanParameterArrayResponse,
            Map<String, dynamic>
          >(booleanArray, (value) => value.toMap()),
      'booleanValue': booleanValue,
      'doubleArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoDoubleParameterArrayResponse,
            Map<String, dynamic>
          >(doubleArray, (value) => value.toMap()),
      'doubleValue': doubleValue,
      'intArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoIntParameterArrayResponse,
            Map<String, dynamic>
          >(intArray, (value) => value.toMap()),
      'intValue': intValue,
      'protoArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoProtoParameterArrayResponse,
            Map<String, dynamic>
          >(protoArray, (value) => value.toMap()),
      'protoValue': protoValue,
      'serializedObjectValue':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoSerializedObjectParameterResponse,
            Map<String, dynamic>
          >(serializedObjectValue, (value) => value.toMap()),
      'stringArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoStringParameterArrayResponse,
            Map<String, dynamic>
          >(stringArray, (value) => value.toMap()),
      'stringValue': stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanArray: pulumi.decodeObjectInput(
        map['booleanArray'],
        EnterpriseCrmEventbusProtoBooleanParameterArrayResponse.fromMap,
      ),
      booleanValue: pulumi.decodeInput(map['booleanValue'], pulumi.decodeBool),
      doubleArray: pulumi.decodeObjectInput(
        map['doubleArray'],
        EnterpriseCrmEventbusProtoDoubleParameterArrayResponse.fromMap,
      ),
      doubleValue: pulumi.decodeInput(map['doubleValue'], pulumi.decodeNumber),
      intArray: pulumi.decodeObjectInput(
        map['intArray'],
        EnterpriseCrmEventbusProtoIntParameterArrayResponse.fromMap,
      ),
      intValue: pulumi.decodeInput(map['intValue'], pulumi.decodeString),
      protoArray: pulumi.decodeObjectInput(
        map['protoArray'],
        EnterpriseCrmEventbusProtoProtoParameterArrayResponse.fromMap,
      ),
      protoValue: pulumi.decodeInput(
        map['protoValue'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serializedObjectValue: pulumi.decodeObjectInput(
        map['serializedObjectValue'],
        EnterpriseCrmEventbusProtoSerializedObjectParameterResponse.fromMap,
      ),
      stringArray: pulumi.decodeObjectInput(
        map['stringArray'],
        EnterpriseCrmEventbusProtoStringParameterArrayResponse.fromMap,
      ),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
    );
  }
}
