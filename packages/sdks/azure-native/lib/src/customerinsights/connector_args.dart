// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_connector_args_doc}
class const ConnectorArgs({
  /// Name of the connector.
  final pulumi.Input<String?>? connectorName,

  /// The connector properties.
  required final pulumi.Input<Map<String, dynamic>> connectorProperties,

  /// Type of connector.
  required final pulumi.Input<dynamic> connectorType,

  /// Description of the connector.
  final pulumi.Input<String?>? description,

  /// Display name of the connector.
  final pulumi.Input<String?>? displayName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// If this is an internal connector.
  final pulumi.Input<bool?>? isInternal,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorName': ?connectorName,
      'connectorProperties': connectorProperties,
      'connectorType': connectorType,
      'description': ?description,
      'displayName': ?displayName,
      'hubName': hubName,
      'isInternal': ?isInternal,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      connectorProperties: pulumi.decodeInput(
        map['connectorProperties'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      connectorType: pulumi.decodeInput(map['connectorType'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      isInternal: pulumi.decodeOptionalInput(
        map['isInternal'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
