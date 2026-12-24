// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_boolean_parameter_array.dart';
import 'enterprise_crm_eventbus_proto_double_parameter_array.dart';
import 'enterprise_crm_eventbus_proto_int_parameter_array.dart';
import 'enterprise_crm_eventbus_proto_proto_parameter_array.dart';
import 'enterprise_crm_eventbus_proto_serialized_object_parameter.dart';
import 'enterprise_crm_eventbus_proto_string_parameter_array.dart';

/// LINT.IfChange To support various types of parameter values. Next available id: 14
class const EnterpriseCrmEventbusProtoParameterValueType({
  final pulumi.Input<EnterpriseCrmEventbusProtoBooleanParameterArray?>?
  booleanArray,
  final pulumi.Input<bool?>? booleanValue,
  final pulumi.Input<EnterpriseCrmEventbusProtoDoubleParameterArray?>?
  doubleArray,
  final pulumi.Input<double?>? doubleValue,
  final pulumi.Input<EnterpriseCrmEventbusProtoIntParameterArray?>? intArray,
  final pulumi.Input<String?>? intValue,
  final pulumi.Input<EnterpriseCrmEventbusProtoProtoParameterArray?>?
  protoArray,
  final pulumi.Input<Map<String, String>?>? protoValue,
  final pulumi.Input<EnterpriseCrmEventbusProtoSerializedObjectParameter?>?
  serializedObjectValue,
  final pulumi.Input<EnterpriseCrmEventbusProtoStringParameterArray?>?
  stringArray,
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoBooleanParameterArray,
            Map<String, dynamic>
          >(booleanArray, (value) => value.toMap()),
      'booleanValue': ?booleanValue,
      'doubleArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoDoubleParameterArray,
            Map<String, dynamic>
          >(doubleArray, (value) => value.toMap()),
      'doubleValue': ?doubleValue,
      'intArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoIntParameterArray,
            Map<String, dynamic>
          >(intArray, (value) => value.toMap()),
      'intValue': ?intValue,
      'protoArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoProtoParameterArray,
            Map<String, dynamic>
          >(protoArray, (value) => value.toMap()),
      'protoValue': ?protoValue,
      'serializedObjectValue':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoSerializedObjectParameter,
            Map<String, dynamic>
          >(serializedObjectValue, (value) => value.toMap()),
      'stringArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoStringParameterArray,
            Map<String, dynamic>
          >(stringArray, (value) => value.toMap()),
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanArray: pulumi.decodeOptionalObjectInput(
        map['booleanArray'],
        EnterpriseCrmEventbusProtoBooleanParameterArray.fromMap,
      ),
      booleanValue: pulumi.decodeOptionalInput(
        map['booleanValue'],
        pulumi.decodeBool,
      ),
      doubleArray: pulumi.decodeOptionalObjectInput(
        map['doubleArray'],
        EnterpriseCrmEventbusProtoDoubleParameterArray.fromMap,
      ),
      doubleValue: pulumi.decodeOptionalInput(
        map['doubleValue'],
        pulumi.decodeNumber,
      ),
      intArray: pulumi.decodeOptionalObjectInput(
        map['intArray'],
        EnterpriseCrmEventbusProtoIntParameterArray.fromMap,
      ),
      intValue: pulumi.decodeOptionalInput(
        map['intValue'],
        pulumi.decodeString,
      ),
      protoArray: pulumi.decodeOptionalObjectInput(
        map['protoArray'],
        EnterpriseCrmEventbusProtoProtoParameterArray.fromMap,
      ),
      protoValue: pulumi.decodeOptionalInput(
        map['protoValue'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serializedObjectValue: pulumi.decodeOptionalObjectInput(
        map['serializedObjectValue'],
        EnterpriseCrmEventbusProtoSerializedObjectParameter.fromMap,
      ),
      stringArray: pulumi.decodeOptionalObjectInput(
        map['stringArray'],
        EnterpriseCrmEventbusProtoStringParameterArray.fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
