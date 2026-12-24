// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'date_response.dart';

/// Definition of a single value with generic type.
class const ValueResponse({
  required final pulumi.Input<bool> booleanValue,
  required final pulumi.Input<DateResponse> dateValue,
  required final pulumi.Input<double> doubleValue,
  required final pulumi.Input<String> integerValue,
  required final pulumi.Input<String> stringValue,
  required final pulumi.Input<String> timestampValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': booleanValue,
      'dateValue':
          pulumi.Input.mapInputValue<DateResponse, Map<String, dynamic>>(
            dateValue,
            (value) => value.toMap(),
          ),
      'doubleValue': doubleValue,
      'integerValue': integerValue,
      'stringValue': stringValue,
      'timestampValue': timestampValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanValue: pulumi.decodeInput(map['booleanValue'], pulumi.decodeBool),
      dateValue: pulumi.decodeObjectInput(
        map['dateValue'],
        DateResponse.fromMap,
      ),
      doubleValue: pulumi.decodeInput(map['doubleValue'], pulumi.decodeNumber),
      integerValue: pulumi.decodeInput(
        map['integerValue'],
        pulumi.decodeString,
      ),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
      timestampValue: pulumi.decodeInput(
        map['timestampValue'],
        pulumi.decodeString,
      ),
    );
  }
}
