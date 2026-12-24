// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'date.dart';

/// Definition of a single value with generic type.
class const Value({
  final pulumi.Input<bool?>? booleanValue,
  final pulumi.Input<Date?>? dateValue,
  final pulumi.Input<double?>? doubleValue,
  final pulumi.Input<String?>? integerValue,
  final pulumi.Input<String?>? stringValue,
  final pulumi.Input<String?>? timestampValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': ?booleanValue,
      'dateValue':
          ?pulumi.Input.mapOptionalInputValue<Date, Map<String, dynamic>>(
            dateValue,
            (value) => value.toMap(),
          ),
      'doubleValue': ?doubleValue,
      'integerValue': ?integerValue,
      'stringValue': ?stringValue,
      'timestampValue': ?timestampValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanValue: pulumi.decodeOptionalInput(
        map['booleanValue'],
        pulumi.decodeBool,
      ),
      dateValue: pulumi.decodeOptionalObjectInput(
        map['dateValue'],
        Date.fromMap,
      ),
      doubleValue: pulumi.decodeOptionalInput(
        map['doubleValue'],
        pulumi.decodeNumber,
      ),
      integerValue: pulumi.decodeOptionalInput(
        map['integerValue'],
        pulumi.decodeString,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
      timestampValue: pulumi.decodeOptionalInput(
        map['timestampValue'],
        pulumi.decodeString,
      ),
    );
  }
}
