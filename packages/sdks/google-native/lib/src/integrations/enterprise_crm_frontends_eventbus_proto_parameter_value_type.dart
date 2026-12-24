// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_frontends_eventbus_proto_boolean_parameter_array.dart';
import 'enterprise_crm_frontends_eventbus_proto_double_parameter_array.dart';
import 'enterprise_crm_frontends_eventbus_proto_int_parameter_array.dart';
import 'enterprise_crm_frontends_eventbus_proto_proto_parameter_array.dart';
import 'enterprise_crm_frontends_eventbus_proto_serialized_object_parameter.dart';
import 'enterprise_crm_frontends_eventbus_proto_string_parameter_array.dart';

/// To support various types of parameter values. Next available id: 14
class const EnterpriseCrmFrontendsEventbusProtoParameterValueType({
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoBooleanParameterArray?>?
  booleanArray,
  final pulumi.Input<bool?>? booleanValue,
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoDoubleParameterArray?>?
  doubleArray,
  final pulumi.Input<double?>? doubleValue,
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoIntParameterArray?>?
  intArray,
  final pulumi.Input<String?>? intValue,
  final pulumi.Input<String?>? jsonValue,
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoProtoParameterArray?>?
  protoArray,
  final pulumi.Input<Map<String, String>?>? protoValue,
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoSerializedObjectParameter?
  >?
  serializedObjectValue,
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoStringParameterArray?>?
  stringArray,
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoBooleanParameterArray,
            Map<String, dynamic>
          >(booleanArray, (value) => value.toMap()),
      'booleanValue': ?booleanValue,
      'doubleArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoDoubleParameterArray,
            Map<String, dynamic>
          >(doubleArray, (value) => value.toMap()),
      'doubleValue': ?doubleValue,
      'intArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoIntParameterArray,
            Map<String, dynamic>
          >(intArray, (value) => value.toMap()),
      'intValue': ?intValue,
      'jsonValue': ?jsonValue,
      'protoArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoProtoParameterArray,
            Map<String, dynamic>
          >(protoArray, (value) => value.toMap()),
      'protoValue': ?protoValue,
      'serializedObjectValue':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoSerializedObjectParameter,
            Map<String, dynamic>
          >(serializedObjectValue, (value) => value.toMap()),
      'stringArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoStringParameterArray,
            Map<String, dynamic>
          >(stringArray, (value) => value.toMap()),
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanArray: pulumi.decodeOptionalObjectInput(
        map['booleanArray'],
        EnterpriseCrmFrontendsEventbusProtoBooleanParameterArray.fromMap,
      ),
      booleanValue: pulumi.decodeOptionalInput(
        map['booleanValue'],
        pulumi.decodeBool,
      ),
      doubleArray: pulumi.decodeOptionalObjectInput(
        map['doubleArray'],
        EnterpriseCrmFrontendsEventbusProtoDoubleParameterArray.fromMap,
      ),
      doubleValue: pulumi.decodeOptionalInput(
        map['doubleValue'],
        pulumi.decodeNumber,
      ),
      intArray: pulumi.decodeOptionalObjectInput(
        map['intArray'],
        EnterpriseCrmFrontendsEventbusProtoIntParameterArray.fromMap,
      ),
      intValue: pulumi.decodeOptionalInput(
        map['intValue'],
        pulumi.decodeString,
      ),
      jsonValue: pulumi.decodeOptionalInput(
        map['jsonValue'],
        pulumi.decodeString,
      ),
      protoArray: pulumi.decodeOptionalObjectInput(
        map['protoArray'],
        EnterpriseCrmFrontendsEventbusProtoProtoParameterArray.fromMap,
      ),
      protoValue: pulumi.decodeOptionalInput(
        map['protoValue'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serializedObjectValue: pulumi.decodeOptionalObjectInput(
        map['serializedObjectValue'],
        EnterpriseCrmFrontendsEventbusProtoSerializedObjectParameter.fromMap,
      ),
      stringArray: pulumi.decodeOptionalObjectInput(
        map['stringArray'],
        EnterpriseCrmFrontendsEventbusProtoStringParameterArray.fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
