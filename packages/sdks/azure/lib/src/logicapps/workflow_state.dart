// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_access_control.dart';
import 'workflow_identity.dart';

/// Input properties used for looking up and filtering Workflow resources.
class const WorkflowState({
  /// A `accessControl` block as defined below.
  final pulumi.Input<WorkflowAccessControl?>? accessControl,

  /// The Access Endpoint for the Logic App Workflow.
  final pulumi.Input<String?>? accessEndpoint,

  /// The list of access endpoint IP addresses of connector.
  final pulumi.Input<List<String>?>? connectorEndpointIpAddresses,

  /// The list of outgoing IP addresses of connector.
  final pulumi.Input<List<String>?>? connectorOutboundIpAddresses,

  /// Is the Logic App Workflow enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// An `identity` block as defined below.
  final pulumi.Input<WorkflowIdentity?>? identity,

  /// The ID of the Integration Service Environment to which this Logic App Workflow belongs. Changing this forces a new Logic App Workflow to be created.
  final pulumi.Input<String?>? integrationServiceEnvironmentId,

  /// Specifies the supported Azure location where the Logic App Workflow exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the integration account linked by this Logic App Workflow.
  final pulumi.Input<String?>? logicAppIntegrationAccountId,

  /// Specifies the name of the Logic App Workflow. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A map of Key-Value pairs.
  ///
  /// &gt; **Note:** Any parameters specified must exist in the Schema defined in `workflowParameters`.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the Resource Group in which the Logic App Workflow should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The list of access endpoint IP addresses of workflow.
  final pulumi.Input<List<String>?>? workflowEndpointIpAddresses,

  /// The list of outgoing IP addresses of workflow.
  final pulumi.Input<List<String>?>? workflowOutboundIpAddresses,

  /// Specifies a map of Key-Value pairs of the Parameter Definitions to use for this Logic App Workflow. The key is the parameter name, and the value is a JSON encoded string of the parameter definition (see: &lt;https://docs.microsoft.com/azure/logic-apps/logic-apps-workflow-definition-language#parameters&gt;).
  final pulumi.Input<Map<String, String>?>? workflowParameters,

  /// Specifies the Schema to use for this Logic App Workflow. Defaults to `https://schema.management.azure.com/providers/Microsoft.Logic/schemas/2016-06-01/workflowdefinition.json#`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? workflowSchema,

  /// Specifies the version of the Schema used for this Logic App Workflow. Defaults to `1.0.0.0`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? workflowVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControl':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowAccessControl,
            Map<String, dynamic>
          >(accessControl, (value) => value.toMap()),
      'accessEndpoint': ?accessEndpoint,
      'connectorEndpointIpAddresses': ?connectorEndpointIpAddresses,
      'connectorOutboundIpAddresses': ?connectorOutboundIpAddresses,
      'enabled': ?enabled,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'integrationServiceEnvironmentId': ?integrationServiceEnvironmentId,
      'location': ?location,
      'logicAppIntegrationAccountId': ?logicAppIntegrationAccountId,
      'name': ?name,
      'parameters': ?parameters,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'workflowEndpointIpAddresses': ?workflowEndpointIpAddresses,
      'workflowOutboundIpAddresses': ?workflowOutboundIpAddresses,
      'workflowParameters': ?workflowParameters,
      'workflowSchema': ?workflowSchema,
      'workflowVersion': ?workflowVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControl: pulumi.decodeOptionalObjectInput(
        map['accessControl'],
        WorkflowAccessControl.fromMap,
      ),
      accessEndpoint: pulumi.decodeOptionalInput(
        map['accessEndpoint'],
        pulumi.decodeString,
      ),
      connectorEndpointIpAddresses: pulumi.decodeOptionalInput(
        map['connectorEndpointIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectorOutboundIpAddresses: pulumi.decodeOptionalInput(
        map['connectorOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        WorkflowIdentity.fromMap,
      ),
      integrationServiceEnvironmentId: pulumi.decodeOptionalInput(
        map['integrationServiceEnvironmentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logicAppIntegrationAccountId: pulumi.decodeOptionalInput(
        map['logicAppIntegrationAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workflowEndpointIpAddresses: pulumi.decodeOptionalInput(
        map['workflowEndpointIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workflowOutboundIpAddresses: pulumi.decodeOptionalInput(
        map['workflowOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workflowParameters: pulumi.decodeOptionalInput(
        map['workflowParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workflowSchema: pulumi.decodeOptionalInput(
        map['workflowSchema'],
        pulumi.decodeString,
      ),
      workflowVersion: pulumi.decodeOptionalInput(
        map['workflowVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
