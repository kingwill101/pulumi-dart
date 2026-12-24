// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_double_array_response.dart';
import 'enterprise_crm_eventbus_proto_int_array_response.dart';
import 'enterprise_crm_eventbus_proto_string_array_response.dart';

/// Used for define type for values. Currently supported value types include int, string, double, array, and any proto message.
class const EnterpriseCrmEventbusProtoValueTypeResponse({
  required final pulumi.Input<bool> booleanValue,
  required final pulumi.Input<EnterpriseCrmEventbusProtoDoubleArrayResponse>
  doubleArray,
  required final pulumi.Input<double> doubleValue,
  required final pulumi.Input<EnterpriseCrmEventbusProtoIntArrayResponse>
  intArray,
  required final pulumi.Input<String> intValue,
  required final pulumi.Input<Map<String, String>> protoValue,
  required final pulumi.Input<EnterpriseCrmEventbusProtoStringArrayResponse>
  stringArray,
  required final pulumi.Input<String> stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': booleanValue,
      'doubleArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoDoubleArrayResponse,
            Map<String, dynamic>
          >(doubleArray, (value) => value.toMap()),
      'doubleValue': doubleValue,
      'intArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoIntArrayResponse,
            Map<String, dynamic>
          >(intArray, (value) => value.toMap()),
      'intValue': intValue,
      'protoValue': protoValue,
      'stringArray':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoStringArrayResponse,
            Map<String, dynamic>
          >(stringArray, (value) => value.toMap()),
      'stringValue': stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanValue: pulumi.decodeInput(map['booleanValue'], pulumi.decodeBool),
      doubleArray: pulumi.decodeObjectInput(
        map['doubleArray'],
        EnterpriseCrmEventbusProtoDoubleArrayResponse.fromMap,
      ),
      doubleValue: pulumi.decodeInput(map['doubleValue'], pulumi.decodeNumber),
      intArray: pulumi.decodeObjectInput(
        map['intArray'],
        EnterpriseCrmEventbusProtoIntArrayResponse.fromMap,
      ),
      intValue: pulumi.decodeInput(map['intValue'], pulumi.decodeString),
      protoValue: pulumi.decodeInput(
        map['protoValue'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      stringArray: pulumi.decodeObjectInput(
        map['stringArray'],
        EnterpriseCrmEventbusProtoStringArrayResponse.fromMap,
      ),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
    );
  }
}
