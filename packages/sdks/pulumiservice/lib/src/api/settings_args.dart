// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_deployments_settings_args_doc}
/// The set of arguments for Settings.
/// {@endtemplate}
/// {@macro pulumi_api_deployments_settings_args_doc}
class const SettingsArgs({
  /// The identifier of the agent pool to use for deployments.
  final pulumi.Input<String?>? agentPoolID,

  /// Cache options for the deployment.
  final pulumi.Input<dynamic>? cacheOptions,

  /// The executor context defining the execution environment.
  final pulumi.Input<dynamic>? executorContext,

  /// GitHub-specific deployment settings
  final pulumi.Input<dynamic>? gitHub,

  /// The operation context defining pre-run and post-run commands and environment variables.
  final pulumi.Input<dynamic>? operationContext,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,

  /// The source context defining where the source code is located.
  final pulumi.Input<dynamic>? sourceContext,

  /// The stack name
  required final pulumi.Input<String> stackName,

  /// A tag to identify the deployment settings configuration.
  final pulumi.Input<String?>? tag,

  /// VCS provider settings
  final pulumi.Input<dynamic>? vcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPoolID': ?agentPoolID,
      'cacheOptions': ?cacheOptions,
      'executorContext': ?executorContext,
      'gitHub': ?gitHub,
      'operationContext': ?operationContext,
      'orgName': orgName,
      'projectName': projectName,
      'sourceContext': ?sourceContext,
      'stackName': stackName,
      'tag': ?tag,
      'vcs': ?vcs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolID: pulumi.decodeOptionalInput(
        map['agentPoolID'],
        pulumi.decodeString,
      ),
      cacheOptions: pulumi.decodeOptionalInput(
        map['cacheOptions'],
        (value) => value,
      ),
      executorContext: pulumi.decodeOptionalInput(
        map['executorContext'],
        (value) => value,
      ),
      gitHub: pulumi.decodeOptionalInput(map['gitHub'], (value) => value),
      operationContext: pulumi.decodeOptionalInput(
        map['operationContext'],
        (value) => value,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      sourceContext: pulumi.decodeOptionalInput(
        map['sourceContext'],
        (value) => value,
      ),
      stackName: pulumi.decodeInput(map['stackName'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      vcs: pulumi.decodeOptionalInput(map['vcs'], (value) => value),
    );
  }
}
