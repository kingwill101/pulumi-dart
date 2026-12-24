// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connector Info Base properties
class const ConnectorInfoBase({
  /// Connector Class
  final pulumi.Input<dynamic>? connectorClass,

  /// Connector Id
  final pulumi.Input<String?>? connectorId,

  /// Connector Name
  final pulumi.Input<String?>? connectorName,

  /// Connector Status
  final pulumi.Input<dynamic>? connectorState,

  /// Connector Type
  final pulumi.Input<dynamic>? connectorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorClass': ?connectorClass,
      'connectorId': ?connectorId,
      'connectorName': ?connectorName,
      'connectorState': ?connectorState,
      'connectorType': ?connectorType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorClass: pulumi.decodeOptionalInput(
        map['connectorClass'],
        (value) => value,
      ),
      connectorId: pulumi.decodeOptionalInput(
        map['connectorId'],
        pulumi.decodeString,
      ),
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      connectorState: pulumi.decodeOptionalInput(
        map['connectorState'],
        (value) => value,
      ),
      connectorType: pulumi.decodeOptionalInput(
        map['connectorType'],
        (value) => value,
      ),
    );
  }
}
