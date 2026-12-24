// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_on_unmanage_deployment_stacks_what_if_results_at_resource_group_response.dart';
import 'deny_settings_response.dart';
import 'deployment_parameter_response.dart';
import 'deployment_stacks_debug_setting_response.dart';
import 'deployment_stacks_diagnostic_response.dart';
import 'deployment_stacks_parameters_link_response.dart';
import 'deployment_stacks_what_if_change_response.dart';
import 'error_detail_response.dart';

/// DeploymentStack WhatIfResult Properties
class const DeploymentStacksWhatIfResultPropertiesDeploymentStacksWhatIfResultsAtResourceGroupResponse({
  /// Defines the behavior of resources that are no longer managed after the Deployment stack is updated or deleted.
  required final pulumi.Input<
    ActionOnUnmanageDeploymentStacksWhatIfResultsAtResourceGroupResponse
  >
  actionOnUnmanage,

  /// All of the changes predicted by the deployment stack what-if operation.
  required final pulumi.Input<DeploymentStacksWhatIfChangeResponse> changes,

  /// The correlation id of the last Deployment stack upsert or delete operation. It is in GUID format and is used for tracing.
  required final pulumi.Input<String> correlationId,

  /// The debug setting of the deployment.
  final pulumi.Input<DeploymentStacksDebugSettingResponse?>? debugSetting,

  /// Defines how resources deployed by the stack are locked.
  required final pulumi.Input<DenySettingsResponse> denySettings,

  /// The scope at which the initial deployment should be created. If a scope is not specified, it will default to the scope of the deployment stack. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroupId}'), subscription (format: '/subscriptions/{subscriptionId}'), resource group (format: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}').
  final pulumi.Input<String?>? deploymentScope,

  /// The timestamp for when the deployment stack was last modified. This can be used to determine if the what-if data is still current.
  required final pulumi.Input<String> deploymentStackLastModified,

  /// The deployment stack id to use as the basis for comparison.
  required final pulumi.Input<String> deploymentStackResourceId,

  /// Deployment stack description. Max length of 4096 characters.
  final pulumi.Input<String?>? description,

  /// List of resource diagnostics detected by What-If operation.
  required final pulumi.Input<List<DeploymentStacksDiagnosticResponse>>
  diagnostics,

  /// The error detail.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// Name and value pairs that define the deployment parameters for the template. Use this element when providing the parameter values directly in the request, rather than linking to an existing parameter file. Use either the parametersLink property or the parameters property, but not both.
  final pulumi.Input<Map<String, DeploymentParameterResponse>?>? parameters,

  /// The URI of parameters file. Use this element to link to an existing parameters file. Use either the parametersLink property or the parameters property, but not both.
  final pulumi.Input<DeploymentStacksParametersLinkResponse?>? parametersLink,

  /// State of the deployment stack.
  required final pulumi.Input<String> provisioningState,

  /// The interval to persist the deployment stack what-if result in ISO 8601 format.
  required final pulumi.Input<String> retentionInterval,

  /// The validation level of the deployment stack
  final pulumi.Input<String?>? validationLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionOnUnmanage':
          pulumi.Input.mapInputValue<
            ActionOnUnmanageDeploymentStacksWhatIfResultsAtResourceGroupResponse,
            Map<String, dynamic>
          >(actionOnUnmanage, (value) => value.toMap()),
      'changes':
          pulumi.Input.mapInputValue<
            DeploymentStacksWhatIfChangeResponse,
            Map<String, dynamic>
          >(changes, (value) => value.toMap()),
      'correlationId': correlationId,
      'debugSetting':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksDebugSettingResponse,
            Map<String, dynamic>
          >(debugSetting, (value) => value.toMap()),
      'denySettings':
          pulumi.Input.mapInputValue<
            DenySettingsResponse,
            Map<String, dynamic>
          >(denySettings, (value) => value.toMap()),
      'deploymentScope': ?deploymentScope,
      'deploymentStackLastModified': deploymentStackLastModified,
      'deploymentStackResourceId': deploymentStackResourceId,
      'description': ?description,
      'diagnostics':
          pulumi.Input.mapInputValue<
            List<DeploymentStacksDiagnosticResponse>,
            List<Map<String, dynamic>>
          >(
            diagnostics,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentStacksDiagnosticResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DeploymentParameterResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DeploymentParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parametersLink':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksParametersLinkResponse,
            Map<String, dynamic>
          >(parametersLink, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'retentionInterval': retentionInterval,
      'validationLevel': ?validationLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionOnUnmanage: pulumi.decodeObjectInput(
        map['actionOnUnmanage'],
        ActionOnUnmanageDeploymentStacksWhatIfResultsAtResourceGroupResponse
            .fromMap,
      ),
      changes: pulumi.decodeObjectInput(
        map['changes'],
        DeploymentStacksWhatIfChangeResponse.fromMap,
      ),
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      debugSetting: pulumi.decodeOptionalObjectInput(
        map['debugSetting'],
        DeploymentStacksDebugSettingResponse.fromMap,
      ),
      denySettings: pulumi.decodeObjectInput(
        map['denySettings'],
        DenySettingsResponse.fromMap,
      ),
      deploymentScope: pulumi.decodeOptionalInput(
        map['deploymentScope'],
        pulumi.decodeString,
      ),
      deploymentStackLastModified: pulumi.decodeInput(
        map['deploymentStackLastModified'],
        pulumi.decodeString,
      ),
      deploymentStackResourceId: pulumi.decodeInput(
        map['deploymentStackResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diagnostics: pulumi.decodeInput(
        map['diagnostics'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentStacksDiagnosticResponse.fromMap,
        ),
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, DeploymentParameterResponse.fromMap),
      ),
      parametersLink: pulumi.decodeOptionalObjectInput(
        map['parametersLink'],
        DeploymentStacksParametersLinkResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retentionInterval: pulumi.decodeInput(
        map['retentionInterval'],
        pulumi.decodeString,
      ),
      validationLevel: pulumi.decodeOptionalInput(
        map['validationLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
