// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_on_unmanage.dart';
import 'deny_settings.dart';
import 'deployment_extension_config_item.dart';
import 'deployment_external_input.dart';
import 'deployment_external_input_definition.dart';
import 'deployment_parameter.dart';
import 'deployment_stacks_debug_setting.dart';
import 'deployment_stacks_parameters_link.dart';
import 'deployment_stacks_template_link.dart';

/// DeploymentStack WhatIfResult Properties
class const DeploymentStacksWhatIfResultProperties({
  /// Defines the behavior of resources that are no longer managed after the Deployment stack is updated or deleted.
  required final pulumi.Input<ActionOnUnmanage> actionOnUnmanage,

  /// The debug setting of the deployment.
  final pulumi.Input<DeploymentStacksDebugSetting?>? debugSetting,

  /// Defines how resources deployed by the stack are locked.
  required final pulumi.Input<DenySettings> denySettings,

  /// The scope at which the initial deployment should be created. If a scope is not specified, it will default to the scope of the deployment stack. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroupId}'), subscription (format: '/subscriptions/{subscriptionId}'), resource group (format: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}').
  final pulumi.Input<String?>? deploymentScope,

  /// The deployment stack id to use as the basis for comparison.
  required final pulumi.Input<String> deploymentStackResourceId,

  /// Deployment stack description. Max length of 4096 characters.
  final pulumi.Input<String?>? description,

  /// The deployment extension configs. Keys of this object are extension aliases as defined in the deployment template.
  final pulumi.Input<Map<String, Map<String, DeploymentExtensionConfigItem>>?>?
  extensionConfigs,

  /// External input definitions, used by external tooling to define expected external input values.
  final pulumi.Input<Map<String, DeploymentExternalInputDefinition>?>?
  externalInputDefinitions,

  /// External input values, used by external tooling for parameter evaluation.
  final pulumi.Input<Map<String, DeploymentExternalInput>?>? externalInputs,

  /// Name and value pairs that define the deployment parameters for the template. Use this element when providing the parameter values directly in the request, rather than linking to an existing parameter file. Use either the parametersLink property or the parameters property, but not both.
  final pulumi.Input<Map<String, DeploymentParameter>?>? parameters,

  /// The URI of parameters file. Use this element to link to an existing parameters file. Use either the parametersLink property or the parameters property, but not both.
  final pulumi.Input<DeploymentStacksParametersLink?>? parametersLink,

  /// The interval to persist the deployment stack what-if result in ISO 8601 format.
  required final pulumi.Input<String> retentionInterval,

  /// The template content. You use this element when you want to pass the template syntax directly in the request rather than link to an existing template. It can be a JObject or well-formed JSON string. Use either the templateLink property or the template property, but not both.
  final pulumi.Input<dynamic>? template,

  /// The URI of the template. Use either the templateLink property or the template property, but not both.
  final pulumi.Input<DeploymentStacksTemplateLink?>? templateLink,

  /// The validation level of the deployment stack
  final pulumi.Input<dynamic>? validationLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionOnUnmanage':
          pulumi.Input.mapInputValue<ActionOnUnmanage, Map<String, dynamic>>(
            actionOnUnmanage,
            (value) => value.toMap(),
          ),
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
      'deploymentStackResourceId': deploymentStackResourceId,
      'description': ?description,
      'extensionConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, Map<String, DeploymentExtensionConfigItem>>,
            Map<String, Map<String, Map<String, dynamic>>>
          >(
            extensionConfigs,
            (value) =>
                pulumi.Input.encodeMapValues<
                  Map<String, DeploymentExtensionConfigItem>,
                  Map<String, Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeMapValues<
                        DeploymentExtensionConfigItem,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'externalInputDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DeploymentExternalInputDefinition>,
            Map<String, Map<String, dynamic>>
          >(
            externalInputDefinitions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DeploymentExternalInputDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'externalInputs':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DeploymentExternalInput>,
            Map<String, Map<String, dynamic>>
          >(
            externalInputs,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DeploymentExternalInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'retentionInterval': retentionInterval,
      'template': ?template,
      'templateLink':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStacksTemplateLink,
            Map<String, dynamic>
          >(templateLink, (value) => value.toMap()),
      'validationLevel': ?validationLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionOnUnmanage: pulumi.decodeObjectInput(
        map['actionOnUnmanage'],
        ActionOnUnmanage.fromMap,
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
      deploymentStackResourceId: pulumi.decodeInput(
        map['deploymentStackResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      extensionConfigs: pulumi.decodeOptionalInput(
        map['extensionConfigs'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeObjectMap(
            value,
            DeploymentExtensionConfigItem.fromMap,
          ),
        ),
      ),
      externalInputDefinitions: pulumi.decodeOptionalInput(
        map['externalInputDefinitions'],
        (value) => pulumi.decodeObjectMap(
          value,
          DeploymentExternalInputDefinition.fromMap,
        ),
      ),
      externalInputs: pulumi.decodeOptionalInput(
        map['externalInputs'],
        (value) =>
            pulumi.decodeObjectMap(value, DeploymentExternalInput.fromMap),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(value, DeploymentParameter.fromMap),
      ),
      parametersLink: pulumi.decodeOptionalObjectInput(
        map['parametersLink'],
        DeploymentStacksParametersLink.fromMap,
      ),
      retentionInterval: pulumi.decodeInput(
        map['retentionInterval'],
        pulumi.decodeString,
      ),
      template: pulumi.decodeOptionalInput(map['template'], (value) => value),
      templateLink: pulumi.decodeOptionalObjectInput(
        map['templateLink'],
        DeploymentStacksTemplateLink.fromMap,
      ),
      validationLevel: pulumi.decodeOptionalInput(
        map['validationLevel'],
        (value) => value,
      ),
    );
  }
}
