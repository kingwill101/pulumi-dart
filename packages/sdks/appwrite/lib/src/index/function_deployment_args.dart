import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_deployment_timeouts.dart';

/// {@template pulumi_index_function_deployment_function_deployment_args_doc}
/// The set of arguments for FunctionDeployment.
/// {@endtemplate}
/// {@macro pulumi_index_function_deployment_function_deployment_args_doc}
class const FunctionDeploymentArgs({
  /// Whether to activate this deployment after creation. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? activate,

  /// Hash of the code file for drift detection. Use filesha256() to compute. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? codeHash,

  /// Local path to the code tar.gz file to upload. Required when sourceType is code. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? codePath,

  /// Build commands for code deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? commands,

  /// The entrypoint file for code deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? entrypoint,

  /// The function ID this deployment belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> functionId,

  /// Repository owner for template deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? owner,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Reference value for template deployments (e.g. branch name, tag, or commit hash). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? reference,

  /// Repository name for template deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? repository,

  /// Root directory in the repository for template deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? rootDirectory,

  /// The deployment source type. Must be one of "code" or "template". Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceType,
  final pulumi.Input<FunctionDeploymentTimeouts?>? timeouts,

  /// Reference type for template deployments (e.g. "branch", "tag", "commit"). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// Whether to wait for the deployment to reach ready status before completing. Defaults to true.
  final pulumi.Input<bool?>? waitForReady,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activate': ?activate,
      'codeHash': ?codeHash,
      'codePath': ?codePath,
      'commands': ?commands,
      'entrypoint': ?entrypoint,
      'functionId': functionId,
      'owner': ?owner,
      'projectId': ?projectId,
      'reference': ?reference,
      'repository': ?repository,
      'rootDirectory': ?rootDirectory,
      'sourceType': sourceType,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionDeploymentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
      'waitForReady': ?waitForReady,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activate: pulumi.decodeOptionalInput(map['activate'], pulumi.decodeBool),
      codeHash: pulumi.decodeOptionalInput(
        map['codeHash'],
        pulumi.decodeString,
      ),
      codePath: pulumi.decodeOptionalInput(
        map['codePath'],
        pulumi.decodeString,
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        pulumi.decodeString,
      ),
      entrypoint: pulumi.decodeOptionalInput(
        map['entrypoint'],
        pulumi.decodeString,
      ),
      functionId: pulumi.decodeInput(map['functionId'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      reference: pulumi.decodeOptionalInput(
        map['reference'],
        pulumi.decodeString,
      ),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
      rootDirectory: pulumi.decodeOptionalInput(
        map['rootDirectory'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FunctionDeploymentTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      waitForReady: pulumi.decodeOptionalInput(
        map['waitForReady'],
        pulumi.decodeBool,
      ),
    );
  }
}
