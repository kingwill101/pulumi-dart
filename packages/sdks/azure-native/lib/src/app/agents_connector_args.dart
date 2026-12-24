// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_connector_properties.dart';

/// {@template pulumi_app_agents_connector_args_doc}
/// The set of arguments for AgentsConnector.
/// {@endtemplate}
/// {@macro pulumi_app_agents_connector_args_doc}
class const AgentsConnectorArgs({
  /// The name of the Agent
  required final pulumi.Input<String> agentName,

  /// The name of the AgentConnector
  final pulumi.Input<String?>? connectorName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<AgentConnectorProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': agentName,
      'connectorName': ?connectorName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AgentConnectorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeInput(map['agentName'], pulumi.decodeString),
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AgentConnectorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
