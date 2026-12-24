// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data type and value of a parameter.
class const GoogleCloudChannelV1ValueResponse({
  /// Represents a boolean value.
  required final pulumi.Input<bool> boolValue,

  /// Represents a double value.
  required final pulumi.Input<double> doubleValue,

  /// Represents an int64 value.
  required final pulumi.Input<String> int64Value,

  /// Represents an 'Any' proto value.
  required final pulumi.Input<Map<String, String>> protoValue,

  /// Represents a string value.
  required final pulumi.Input<String> stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolValue': boolValue,
      'doubleValue': doubleValue,
      'int64Value': int64Value,
      'protoValue': protoValue,
      'stringValue': stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolValue: pulumi.decodeInput(map['boolValue'], pulumi.decodeBool),
      doubleValue: pulumi.decodeInput(map['doubleValue'], pulumi.decodeNumber),
      int64Value: pulumi.decodeInput(map['int64Value'], pulumi.decodeString),
      protoValue: pulumi.decodeInput(
        map['protoValue'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
    );
  }
}
