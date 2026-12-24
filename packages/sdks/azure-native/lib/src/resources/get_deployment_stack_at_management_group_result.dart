// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_on_unmanage_response.dart';
import 'deny_settings_response.dart';
import 'deployment_parameter_response.dart';
import 'deployment_stacks_debug_setting_response.dart';
import 'deployment_stacks_parameters_link_response.dart';
import 'error_detail_response.dart';
import 'managed_resource_reference_response.dart';
import 'resource_reference_extended_response.dart';
import 'resource_reference_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDeploymentStackAtManagementGroup.
class const GetDeploymentStackAtManagementGroupResult({
  /// Defines the behavior of resources that are no longer managed after the Deployment stack is updated or deleted.
  final ActionOnUnmanageResponse? actionOnUnmanage,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The correlation id of the last Deployment stack upsert or delete operation. It is in GUID format and is used for tracing.
  final String? correlationId,

  /// The debug setting of the deployment.
  final DeploymentStacksDebugSettingResponse? debugSetting,

  /// An array of resources that were deleted during the most recent Deployment stack update. Deleted means that the resource was removed from the template and relevant deletion operations were specified.
  final List<ResourceReferenceResponse>? deletedResources,

  /// Defines how resources deployed by the stack are locked.
  final DenySettingsResponse? denySettings,

  /// The resourceId of the deployment resource created by the deployment stack.
  final String? deploymentId,

  /// The scope at which the initial deployment should be created. If a scope is not specified, it will default to the scope of the deployment stack. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroupId}'), subscription (format: '/subscriptions/{subscriptionId}'), resource group (format: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}').
  final String? deploymentScope,

  /// Deployment stack description. Max length of 4096 characters.
  final String? description,

  /// An array of resources that were detached during the most recent Deployment stack update. Detached means that the resource was removed from the template, but no relevant deletion operations were specified. So, the resource still exists while no longer being associated with the stack.
  final List<ResourceReferenceResponse>? detachedResources,

  /// The duration of the last successful Deployment stack update.
  final String? duration,

  /// The error detail.
  final ErrorDetailResponse? error,

  /// An array of resources that failed to reach goal state during the most recent update. Each resourceId is accompanied by an error message.
  final List<ResourceReferenceExtendedResponse>? failedResources,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives. Required for subscription and management group scoped stacks. The location is inherited from the resource group for resource group scoped stacks.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The outputs of the deployment resource created by the deployment stack.
  final dynamic outputs,

  /// Name and value pairs that define the deployment parameters for the template. Use this element when providing the parameter values directly in the request, rather than linking to an existing parameter file. Use either the parametersLink property or the parameters property, but not both.
  final Map<String, DeploymentParameterResponse>? parameters,

  /// The URI of parameters file. Use this element to link to an existing parameters file. Use either the parametersLink property or the parameters property, but not both.
  final DeploymentStacksParametersLinkResponse? parametersLink,

  /// State of the deployment stack.
  final String? provisioningState,

  /// An array of resources currently managed by the deployment stack.
  final List<ManagedResourceReferenceResponse>? resources,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionOnUnmanage': ?actionOnUnmanage?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'correlationId': ?correlationId,
      'debugSetting': ?debugSetting?.toMap(),
      'deletedResources': ?switch (deletedResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'denySettings': ?denySettings?.toMap(),
      'deploymentId': ?deploymentId,
      'deploymentScope': ?deploymentScope,
      'description': ?description,
      'detachedResources': ?switch (detachedResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'duration': ?duration,
      'error': ?error?.toMap(),
      'failedResources': ?switch (failedResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceReferenceExtendedResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'outputs': ?outputs,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            DeploymentParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'parametersLink': ?parametersLink?.toMap(),
      'provisioningState': ?provisioningState,
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagedResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionOnUnmanage: pulumi.decodeNullableObject(
        map['actionOnUnmanage'],
        ActionOnUnmanageResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      correlationId: pulumi.decodeOptional(
        map['correlationId'],
        pulumi.decodeString,
      ),
      debugSetting: pulumi.decodeNullableObject(
        map['debugSetting'],
        DeploymentStacksDebugSettingResponse.fromMap,
      ),
      deletedResources: pulumi.decodeOptional(
        map['deletedResources'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      denySettings: pulumi.decodeNullableObject(
        map['denySettings'],
        DenySettingsResponse.fromMap,
      ),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      deploymentScope: pulumi.decodeOptional(
        map['deploymentScope'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      detachedResources: pulumi.decodeOptional(
        map['detachedResources'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      failedResources: pulumi.decodeOptional(
        map['failedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceReferenceExtendedResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputs: pulumi.decodeOptional(map['outputs'], (value) => value),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, DeploymentParameterResponse.fromMap),
      ),
      parametersLink: pulumi.decodeNullableObject(
        map['parametersLink'],
        DeploymentStacksParametersLinkResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedResourceReferenceResponse.fromMap,
        ),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
