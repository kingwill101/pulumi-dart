// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_space_connector_properties.dart';

/// {@template pulumi_app_agent_spaces_connector_args_doc}
/// The set of arguments for AgentSpacesConnector.
/// {@endtemplate}
/// {@macro pulumi_app_agent_spaces_connector_args_doc}
class const AgentSpacesConnectorArgs({
  /// The name of the AgentSpace
  required final pulumi.Input<String> agentSpaceName,

  /// The name of the AgentSpaceConnector
  final pulumi.Input<String?>? connectorName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<AgentSpaceConnectorProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpaceName': agentSpaceName,
      'connectorName': ?connectorName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AgentSpaceConnectorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentSpaceName: pulumi.decodeInput(
        map['agentSpaceName'],
        pulumi.decodeString,
      ),
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AgentSpaceConnectorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
