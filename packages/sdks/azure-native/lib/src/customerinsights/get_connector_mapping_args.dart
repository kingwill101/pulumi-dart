// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_get_connector_mapping_args_doc}
/// Arguments for getConnectorMapping.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_get_connector_mapping_args_doc}
class const GetConnectorMappingArgs({
  /// The name of the connector.
  required final pulumi.Input<String> connectorName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the connector mapping.
  required final pulumi.Input<String> mappingName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorName': connectorName,
      'hubName': hubName,
      'mappingName': mappingName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorName: pulumi.decodeInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      mappingName: pulumi.decodeInput(map['mappingName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
