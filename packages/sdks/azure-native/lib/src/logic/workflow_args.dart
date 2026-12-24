// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_access_control_configuration.dart';
import 'flow_endpoints_configuration.dart';
import 'managed_service_identity.dart';
import 'resource_reference.dart';
import 'workflow_parameter.dart';

/// {@template pulumi_logic_workflow_args_doc}
/// The set of arguments for Workflow.
/// {@endtemplate}
/// {@macro pulumi_logic_workflow_args_doc}
class const WorkflowArgs({
  /// The access control configuration.
  final pulumi.Input<FlowAccessControlConfiguration?>? accessControl,

  /// The definition.
  final pulumi.Input<dynamic>? definition,

  /// The endpoints configuration.
  final pulumi.Input<FlowEndpointsConfiguration?>? endpointsConfiguration,

  /// Managed service identity properties.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The integration account.
  final pulumi.Input<ResourceReference?>? integrationAccount,

  /// The integration service environment.
  final pulumi.Input<ResourceReference?>? integrationServiceEnvironment,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The parameters.
  final pulumi.Input<Map<String, WorkflowParameter>?>? parameters,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The state.
  final pulumi.Input<dynamic>? state,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The workflow name.
  final pulumi.Input<String?>? workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControl':
          ?pulumi.Input.mapOptionalInputValue<
            FlowAccessControlConfiguration,
            Map<String, dynamic>
          >(accessControl, (value) => value.toMap()),
      'definition': ?definition,
      'endpointsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FlowEndpointsConfiguration,
            Map<String, dynamic>
          >(endpointsConfiguration, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'integrationAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(integrationAccount, (value) => value.toMap()),
      'integrationServiceEnvironment':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(integrationServiceEnvironment, (value) => value.toMap()),
      'location': ?location,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, WorkflowParameter>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  WorkflowParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'state': ?state,
      'tags': ?tags,
      'workflowName': ?workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControl: pulumi.decodeOptionalObjectInput(
        map['accessControl'],
        FlowAccessControlConfiguration.fromMap,
      ),
      definition: pulumi.decodeOptionalInput(
        map['definition'],
        (value) => value,
      ),
      endpointsConfiguration: pulumi.decodeOptionalObjectInput(
        map['endpointsConfiguration'],
        FlowEndpointsConfiguration.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      integrationAccount: pulumi.decodeOptionalObjectInput(
        map['integrationAccount'],
        ResourceReference.fromMap,
      ),
      integrationServiceEnvironment: pulumi.decodeOptionalObjectInput(
        map['integrationServiceEnvironment'],
        ResourceReference.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(value, WorkflowParameter.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workflowName: pulumi.decodeOptionalInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
