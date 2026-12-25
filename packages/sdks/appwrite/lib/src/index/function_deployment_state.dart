import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_deployment_timeouts.dart';

/// Input properties used for looking up and filtering FunctionDeployment resources.
class const FunctionDeploymentState({
  /// Whether to activate this deployment after creation. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? activate,

  /// The build duration in seconds.
  final pulumi.Input<int?>? buildDuration,

  /// The build logs.
  final pulumi.Input<String?>? buildLogs,

  /// The build output size in bytes.
  final pulumi.Input<int?>? buildSize,

  /// Hash of the code file for drift detection. Use filesha256() to compute. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? codeHash,

  /// Local path to the code tar.gz file to upload. Required when sourceType is code. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? codePath,

  /// Build commands for code deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? commands,

  /// The deployment creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The entrypoint file for code deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? entrypoint,

  /// The function ID this deployment belongs to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? functionId,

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

  /// The source code size in bytes.
  final pulumi.Input<int?>? sourceSize,

  /// The deployment source type. Must be one of "code" or "template". Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceType,

  /// The deployment build status.
  final pulumi.Input<String?>? status,
  final pulumi.Input<FunctionDeploymentTimeouts?>? timeouts,

  /// The total size in bytes.
  final pulumi.Input<int?>? totalSize,

  /// Reference type for template deployments (e.g. "branch", "tag", "commit"). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The deployment last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// Whether to wait for the deployment to reach ready status before completing. Defaults to true.
  final pulumi.Input<bool?>? waitForReady,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activate': ?activate,
      'buildDuration': ?buildDuration,
      'buildLogs': ?buildLogs,
      'buildSize': ?buildSize,
      'codeHash': ?codeHash,
      'codePath': ?codePath,
      'commands': ?commands,
      'createdAt': ?createdAt,
      'entrypoint': ?entrypoint,
      'functionId': ?functionId,
      'owner': ?owner,
      'projectId': ?projectId,
      'reference': ?reference,
      'repository': ?repository,
      'rootDirectory': ?rootDirectory,
      'sourceSize': ?sourceSize,
      'sourceType': ?sourceType,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionDeploymentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'totalSize': ?totalSize,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'waitForReady': ?waitForReady,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activate: pulumi.decodeOptionalInput(map['activate'], pulumi.decodeBool),
      buildDuration: pulumi.decodeOptionalInput(
        map['buildDuration'],
        pulumi.decodeInt,
      ),
      buildLogs: pulumi.decodeOptionalInput(
        map['buildLogs'],
        pulumi.decodeString,
      ),
      buildSize: pulumi.decodeOptionalInput(map['buildSize'], pulumi.decodeInt),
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      entrypoint: pulumi.decodeOptionalInput(
        map['entrypoint'],
        pulumi.decodeString,
      ),
      functionId: pulumi.decodeOptionalInput(
        map['functionId'],
        pulumi.decodeString,
      ),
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
      sourceSize: pulumi.decodeOptionalInput(
        map['sourceSize'],
        pulumi.decodeInt,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FunctionDeploymentTimeouts.fromMap,
      ),
      totalSize: pulumi.decodeOptionalInput(map['totalSize'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      waitForReady: pulumi.decodeOptionalInput(
        map['waitForReady'],
        pulumi.decodeBool,
      ),
    );
  }
}
