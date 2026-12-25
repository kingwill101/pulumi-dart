import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_deployment_timeouts.dart';

/// {@template pulumi_index_site_deployment_site_deployment_args_doc}
/// The set of arguments for SiteDeployment.
/// {@endtemplate}
/// {@macro pulumi_index_site_deployment_site_deployment_args_doc}
class const SiteDeploymentArgs({
  /// Whether to activate this deployment after creation. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? activate,

  /// Custom build command for code deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? buildCommand,

  /// Hash of the code file for drift detection. Use filesha256() to compute. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? codeHash,

  /// Local path to the code file to upload. Required when sourceType is code. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? codePath,

  /// Custom install command for code deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? installCommand,

  /// Build output directory for code deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? outputDirectory,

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

  /// The site ID this deployment belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> siteId,

  /// The deployment source type. Must be one of "code" or "template". Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceType,
  final pulumi.Input<SiteDeploymentTimeouts?>? timeouts,

  /// Reference type for template deployments (e.g. "branch", "tag", "commit"). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// Whether to wait for the deployment to reach ready status before completing. Defaults to true.
  final pulumi.Input<bool?>? waitForReady,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activate': ?activate,
      'buildCommand': ?buildCommand,
      'codeHash': ?codeHash,
      'codePath': ?codePath,
      'installCommand': ?installCommand,
      'outputDirectory': ?outputDirectory,
      'owner': ?owner,
      'projectId': ?projectId,
      'reference': ?reference,
      'repository': ?repository,
      'rootDirectory': ?rootDirectory,
      'siteId': siteId,
      'sourceType': sourceType,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SiteDeploymentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
      'waitForReady': ?waitForReady,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activate: pulumi.decodeOptionalInput(map['activate'], pulumi.decodeBool),
      buildCommand: pulumi.decodeOptionalInput(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      codeHash: pulumi.decodeOptionalInput(
        map['codeHash'],
        pulumi.decodeString,
      ),
      codePath: pulumi.decodeOptionalInput(
        map['codePath'],
        pulumi.decodeString,
      ),
      installCommand: pulumi.decodeOptionalInput(
        map['installCommand'],
        pulumi.decodeString,
      ),
      outputDirectory: pulumi.decodeOptionalInput(
        map['outputDirectory'],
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
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SiteDeploymentTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      waitForReady: pulumi.decodeOptionalInput(
        map['waitForReady'],
        pulumi.decodeBool,
      ),
    );
  }
}
