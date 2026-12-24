// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_on_unmanage.dart';
import 'deny_settings.dart';
import 'deployment_parameter.dart';
import 'deployment_stacks_debug_setting.dart';
import 'deployment_stacks_parameters_link.dart';
import 'deployment_stacks_template_link.dart';

/// {@template pulumi_resources_deployment_stack_at_resource_group_args_doc}
/// The set of arguments for DeploymentStackAtResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_resources_deployment_stack_at_resource_group_args_doc}
class const DeploymentStackAtResourceGroupArgs({
  /// Defines the behavior of resources that are no longer managed after the Deployment stack is updated or deleted.
  required final pulumi.Input<ActionOnUnmanage> actionOnUnmanage,

  /// Flag to bypass service errors that indicate the stack resource list is not correctly synchronized.
  final pulumi.Input<bool?>? bypassStackOutOfSyncError,

  /// The debug setting of the deployment.
  final pulumi.Input<DeploymentStacksDebugSetting?>? debugSetting,

  /// Defines how resources deployed by the stack are locked.
  required final pulumi.Input<DenySettings> denySettings,

  /// The scope at which the initial deployment should be created. If a scope is not specified, it will default to the scope of the deployment stack. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroupId}'), subscription (format: '/subscriptions/{subscriptionId}'), resource group (format: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}').
  final pulumi.Input<String?>? deploymentScope,

  /// Name of the deployment stack.
  final pulumi.Input<String?>? deploymentStackName,

  /// Deployment stack description. Max length of 4096 characters.
  final pulumi.Input<String?>? description,

  /// The geo-location where the resource lives. Required for subscription and management group scoped stacks. The location is inherited from the resource group for resource group scoped stacks.
  final pulumi.Input<String?>? location,

  /// Name and value pairs that define the deployment parameters for the template. Use this element when providing the parameter values directly in the request, rather than linking to an existing parameter file. Use either the parametersLink property or the parameters property, but not both.
  final pulumi.Input<Map<String, DeploymentParameter>?>? parameters,

  /// The URI of parameters file. Use this element to link to an existing parameters file. Use either the parametersLink property or the parameters property, but not both.
  final pulumi.Input<DeploymentStacksParametersLink?>? parametersLink,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The template content. You use this element when you want to pass the template syntax directly in the request rather than link to an existing template. It can be a JObject or well-formed JSON string. Use either the templateLink property or the template property, but not both.
  final pulumi.Input<dynamic>? template,

  /// The URI of the template. Use either the templateLink property or the template property, but not both.
  final pulumi.Input<DeploymentStacksTemplateLink?>? templateLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionOnUnmanage':
          pulumi.Input.mapInputValue<ActionOnUnmanage, Map<String, dynamic>>(
            actionOnUnmanage,
            (value) => value.toMap(),
          ),
      'bypassStackOutOfSyncError': ?bypassStackOutOfSyncError,
      'debugSetting':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksDebugSetting,
            Map<String, dynamic>
          >(debugSetting, (value) => value.toMap()),
      'denySettings':
          pulumi.Input.mapInputValue<DenySettings, Map<String, dynamic>>(
            denySettings,
            (value) => value.toMap(),
          ),
      'deploymentScope': ?deploymentScope,
      'deploymentStackName': ?deploymentStackName,
      'description': ?description,
      'location': ?location,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DeploymentParameter>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DeploymentParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parametersLink':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksParametersLink,
            Map<String, dynamic>
          >(parametersLink, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'template': ?template,
      'templateLink':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksTemplateLink,
            Map<String, dynamic>
          >(templateLink, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionOnUnmanage: pulumi.decodeObjectInput(
        map['actionOnUnmanage'],
        ActionOnUnmanage.fromMap,
      ),
      bypassStackOutOfSyncError: pulumi.decodeOptionalInput(
        map['bypassStackOutOfSyncError'],
        pulumi.decodeBool,
      ),
      debugSetting: pulumi.decodeOptionalObjectInput(
        map['debugSetting'],
        DeploymentStacksDebugSetting.fromMap,
      ),
      denySettings: pulumi.decodeObjectInput(
        map['denySettings'],
        DenySettings.fromMap,
      ),
      deploymentScope: pulumi.decodeOptionalInput(
        map['deploymentScope'],
        pulumi.decodeString,
      ),
      deploymentStackName: pulumi.decodeOptionalInput(
        map['deploymentStackName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(value, DeploymentParameter.fromMap),
      ),
      parametersLink: pulumi.decodeOptionalObjectInput(
        map['parametersLink'],
        DeploymentStacksParametersLink.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeOptionalInput(map['template'], (value) => value),
      templateLink: pulumi.decodeOptionalObjectInput(
        map['templateLink'],
        DeploymentStacksTemplateLink.fromMap,
      ),
    );
  }
}
