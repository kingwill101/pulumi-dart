// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Agent Connector Properties
class const AgentConnectorPropertiesResponse({
  /// The type of the data connector
  final pulumi.Input<String?>? dataConnectorType,

  /// Data source connection string or endpoint
  final pulumi.Input<String?>? dataSource,

  /// Deployment error message if provisioning failed
  required final pulumi.Input<String> deploymentError,

  /// Endpoint of the connector
  final pulumi.Input<String?>? endpoint,

  /// Additional properties for the data connector which can be used to store custom key-value pairs
  final pulumi.Input<dynamic>? extendedProperties,

  /// Identity used to access the data source
  final pulumi.Input<String?>? identity,

  /// Provisioning state of the connector
  required final pulumi.Input<String> provisioningState,

  /// Source of the data connector - "Agent" when directly stored in agent, "AgentSpace" when inherited
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectorType': ?dataConnectorType,
      'dataSource': ?dataSource,
      'deploymentError': deploymentError,
      'endpoint': ?endpoint,
      'extendedProperties': ?extendedProperties,
      'identity': ?identity,
      'provisioningState': provisioningState,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataConnectorType: pulumi.decodeOptionalInput(
        map['dataConnectorType'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
      deploymentError: pulumi.decodeInput(
        map['deploymentError'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      extendedProperties: pulumi.decodeOptionalInput(
        map['extendedProperties'],
        (value) => value,
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
