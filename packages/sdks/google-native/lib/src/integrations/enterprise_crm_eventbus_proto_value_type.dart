// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_double_array.dart';
import 'enterprise_crm_eventbus_proto_int_array.dart';
import 'enterprise_crm_eventbus_proto_string_array.dart';

/// Used for define type for values. Currently supported value types include int, string, double, array, and any proto message.
class const EnterpriseCrmEventbusProtoValueType({
  final pulumi.Input<bool?>? booleanValue,
  final pulumi.Input<EnterpriseCrmEventbusProtoDoubleArray?>? doubleArray,
  final pulumi.Input<double?>? doubleValue,
  final pulumi.Input<EnterpriseCrmEventbusProtoIntArray?>? intArray,
  final pulumi.Input<String?>? intValue,
  final pulumi.Input<Map<String, String>?>? protoValue,
  final pulumi.Input<EnterpriseCrmEventbusProtoStringArray?>? stringArray,
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': ?booleanValue,
      'doubleArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoDoubleArray,
            Map<String, dynamic>
          >(doubleArray, (value) => value.toMap()),
      'doubleValue': ?doubleValue,
      'intArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoIntArray,
            Map<String, dynamic>
          >(intArray, (value) => value.toMap()),
      'intValue': ?intValue,
      'protoValue': ?protoValue,
      'stringArray':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoStringArray,
            Map<String, dynamic>
          >(stringArray, (value) => value.toMap()),
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanValue: pulumi.decodeOptionalInput(
        map['booleanValue'],
        pulumi.decodeBool,
      ),
      doubleArray: pulumi.decodeOptionalObjectInput(
        map['doubleArray'],
        EnterpriseCrmEventbusProtoDoubleArray.fromMap,
      ),
      doubleValue: pulumi.decodeOptionalInput(
        map['doubleValue'],
        pulumi.decodeNumber,
      ),
      intArray: pulumi.decodeOptionalObjectInput(
        map['intArray'],
        EnterpriseCrmEventbusProtoIntArray.fromMap,
      ),
      intValue: pulumi.decodeOptionalInput(
        map['intValue'],
        pulumi.decodeString,
      ),
      protoValue: pulumi.decodeOptionalInput(
        map['protoValue'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      stringArray: pulumi.decodeOptionalObjectInput(
        map['stringArray'],
        EnterpriseCrmEventbusProtoStringArray.fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
