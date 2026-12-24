// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workflow_identity.dart';

/// Result data returned by getWorkflow.
class const GetWorkflowResult({
  /// The Access Endpoint for the Logic App Workflow
  final String? accessEndpoint,

  /// The list of access endpoint IP addresses of connector.
  final List<String>? connectorEndpointIpAddresses,

  /// The list of outgoing IP addresses of connector.
  final List<String>? connectorOutboundIpAddresses,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetWorkflowIdentity>? identities,

  /// The Azure location where the Logic App Workflow exists.
  final String? location,

  /// The ID of the integration account linked by this Logic App Workflow.
  final String? logicAppIntegrationAccountId,
  final String? name,

  /// A map of Key-Value pairs.
  final Map<String, String>? parameters,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The list of access endpoint IP addresses of workflow.
  final List<String>? workflowEndpointIpAddresses,

  /// The list of outgoing IP addresses of workflow.
  final List<String>? workflowOutboundIpAddresses,

  /// The Schema used for this Logic App Workflow.
  final String? workflowSchema,

  /// The version of the Schema used for this Logic App Workflow. Defaults to `1.0.0.0`.
  final String? workflowVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpoint': ?accessEndpoint,
      'connectorEndpointIpAddresses': ?connectorEndpointIpAddresses,
      'connectorOutboundIpAddresses': ?connectorOutboundIpAddresses,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWorkflowIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'logicAppIntegrationAccountId': ?logicAppIntegrationAccountId,
      'name': ?name,
      'parameters': ?parameters,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'workflowEndpointIpAddresses': ?workflowEndpointIpAddresses,
      'workflowOutboundIpAddresses': ?workflowOutboundIpAddresses,
      'workflowSchema': ?workflowSchema,
      'workflowVersion': ?workflowVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpoint: pulumi.decodeOptional(
        map['accessEndpoint'],
        pulumi.decodeString,
      ),
      connectorEndpointIpAddresses: pulumi.decodeOptional(
        map['connectorEndpointIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectorOutboundIpAddresses: pulumi.decodeOptional(
        map['connectorOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetWorkflowIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logicAppIntegrationAccountId: pulumi.decodeOptional(
        map['logicAppIntegrationAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workflowEndpointIpAddresses: pulumi.decodeOptional(
        map['workflowEndpointIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workflowOutboundIpAddresses: pulumi.decodeOptional(
        map['workflowOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workflowSchema: pulumi.decodeOptional(
        map['workflowSchema'],
        pulumi.decodeString,
      ),
      workflowVersion: pulumi.decodeOptional(
        map['workflowVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
