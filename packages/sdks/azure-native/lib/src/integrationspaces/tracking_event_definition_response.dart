// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The tracking event definition.
class const TrackingEventDefinitionResponse({
  /// The operation name.
  final pulumi.Input<String?>? operationName,

  /// The operation type.
  final pulumi.Input<String?>? operationType,

  /// The properties to be collected for event.
  final pulumi.Input<Map<String, dynamic>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationName': ?operationName,
      'operationType': ?operationType,
      'properties': ?properties,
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
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
