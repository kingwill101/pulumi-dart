// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The tracking correlation context.
class const TrackingCorrelationContextResponse({
  /// The operation name for correlation context.
  final pulumi.Input<String?>? operationName,

  /// The operation type for correlation context.
  final pulumi.Input<String?>? operationType,

  /// The name of the correlation property.
  final pulumi.Input<String?>? propertyName,

  /// The template expression for correlation context property value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationName': ?operationName,
      'operationType': ?operationType,
      'propertyName': ?propertyName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationName: pulumi.decodeOptionalInput(
        map['operationName'],
        pulumi.decodeString,
      ),
      operationType: pulumi.decodeOptionalInput(
        map['operationType'],
        pulumi.decodeString,
      ),
      propertyName: pulumi.decodeOptionalInput(
        map['propertyName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
