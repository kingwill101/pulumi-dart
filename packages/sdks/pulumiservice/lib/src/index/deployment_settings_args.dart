// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_settings_cache_options.dart';
import 'deployment_settings_executor_context.dart';
import 'deployment_settings_github.dart';
import 'deployment_settings_operation_context.dart';
import 'deployment_settings_source_context.dart';
import 'deployment_settings_vcs.dart';

/// {@template pulumi_index_deployment_settings_args_doc}
/// The set of arguments for DeploymentSettings.
/// {@endtemplate}
/// {@macro pulumi_index_deployment_settings_args_doc}
class const DeploymentSettingsArgs({
  /// The agent pool identifier to use for the deployment.
  final pulumi.Input<String?>? agentPoolId,

  /// Dependency cache settings for the deployment
  final pulumi.Input<DeploymentSettingsCacheOptions?>? cacheOptions,

  /// Settings related to the deployment executor.
  final pulumi.Input<DeploymentSettingsExecutorContext?>? executorContext,

  /// GitHub settings for the deployment.
  final pulumi.Input<DeploymentSettingsGithub?>? github,

  /// Settings related to the Pulumi operation environment during the deployment.
  final pulumi.Input<DeploymentSettingsOperationContext?>? operationContext,

  /// Organization name.
  required final pulumi.Input<String> organization,

  /// Project name.
  required final pulumi.Input<String> project,

  /// Settings related to the source of the deployment.
  final pulumi.Input<DeploymentSettingsSourceContext?>? sourceContext,

  /// Stack name.
  required final pulumi.Input<String> stack,

  /// VCS settings for the deployment. Supports Azure DevOps and GitHub via the 'provider' discriminator field.
  final pulumi.Input<DeploymentSettingsVcs?>? vcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPoolId': ?agentPoolId,
      'cacheOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsCacheOptions,
            Map<String, dynamic>
          >(cacheOptions, (value) => value.toMap()),
      'executorContext':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsExecutorContext,
            Map<String, dynamic>
          >(executorContext, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'operationContext':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsOperationContext,
            Map<String, dynamic>
          >(operationContext, (value) => value.toMap()),
      'organization': organization,
      'project': project,
      'sourceContext':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsSourceContext,
            Map<String, dynamic>
          >(sourceContext, (value) => value.toMap()),
      'stack': stack,
      'vcs':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsVcs,
            Map<String, dynamic>
          >(vcs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolId: pulumi.decodeOptionalInput(
        map['agentPoolId'],
        pulumi.decodeString,
      ),
      cacheOptions: pulumi.decodeOptionalObjectInput(
        map['cacheOptions'],
        DeploymentSettingsCacheOptions.fromMap,
      ),
      executorContext: pulumi.decodeOptionalObjectInput(
        map['executorContext'],
        DeploymentSettingsExecutorContext.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        DeploymentSettingsGithub.fromMap,
      ),
      operationContext: pulumi.decodeOptionalObjectInput(
        map['operationContext'],
        DeploymentSettingsOperationContext.fromMap,
      ),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      sourceContext: pulumi.decodeOptionalObjectInput(
        map['sourceContext'],
        DeploymentSettingsSourceContext.fromMap,
      ),
      stack: pulumi.decodeInput(map['stack'], pulumi.decodeString),
      vcs: pulumi.decodeOptionalObjectInput(
        map['vcs'],
        DeploymentSettingsVcs.fromMap,
      ),
    );
  }
}
