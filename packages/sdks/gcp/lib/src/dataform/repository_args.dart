// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_git_remote_settings.dart';
import 'repository_workspace_compilation_overrides.dart';

/// {@template pulumi_dataform_repository_repository_args_doc}
/// The set of arguments for Repository.
/// {@endtemplate}
/// {@macro pulumi_dataform_repository_repository_args_doc}
class const RepositoryArgs({
  /// Policy to control how the repository and its child resources are deleted.
  /// When set to `FORCE`, any child resources of this repository will also be deleted.
  ///
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  ///
  /// Possible values: `DELETE`, `FORCE`, 'PREVENT', 'ABANDON'. Defaults to `DELETE`.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. The repository's user-friendly name.
  final pulumi.Input<String?>? displayName,

  /// Optional. If set, configures this repository to be linked to a Git remote.
  /// Structure is documented below.
  final pulumi.Input<RepositoryGitRemoteSettings?>? gitRemoteSettings,

  /// Optional. The reference to a KMS encryption key. If provided, it will be used to encrypt user data in the repository and all child resources.
  /// It is not possible to add or update the encryption key after the repository is created. Example projects/[kmsProjectId]/locations/[region]/keyRings/[keyRegion]/cryptoKeys/[key]
  final pulumi.Input<String?>? kmsKeyName,

  /// Optional. Repository user labels.
  /// An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The repository's name.
  final pulumi.Input<String?>? name,

  /// Optional. The name of the Secret Manager secret version to be used to interpolate variables into the .npmrc file for package installation operations. Must be in the format projects/*/secrets/*/versions/*. The file itself must be in a JSON format.
  final pulumi.Input<String?>? npmrcEnvironmentVariablesSecretVersion,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A reference to the region
  final pulumi.Input<String?>? region,

  /// The service account to run workflow invocations under.
  final pulumi.Input<String?>? serviceAccount,

  /// If set, fields of workspaceCompilationOverrides override the default compilation settings that are specified in dataform.json when creating workspace-scoped compilation results.
  /// Structure is documented below.
  final pulumi.Input<RepositoryWorkspaceCompilationOverrides?>?
  workspaceCompilationOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'gitRemoteSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryGitRemoteSettings,
            Map<String, dynamic>
          >(gitRemoteSettings, (value) => value.toMap()),
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'name': ?name,
      'npmrcEnvironmentVariablesSecretVersion':
          ?npmrcEnvironmentVariablesSecretVersion,
      'project': ?project,
      'region': ?region,
      'serviceAccount': ?serviceAccount,
      'workspaceCompilationOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryWorkspaceCompilationOverrides,
            Map<String, dynamic>
          >(workspaceCompilationOverrides, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      gitRemoteSettings: pulumi.decodeOptionalObjectInput(
        map['gitRemoteSettings'],
        RepositoryGitRemoteSettings.fromMap,
      ),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      npmrcEnvironmentVariablesSecretVersion: pulumi.decodeOptionalInput(
        map['npmrcEnvironmentVariablesSecretVersion'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      workspaceCompilationOverrides: pulumi.decodeOptionalObjectInput(
        map['workspaceCompilationOverrides'],
        RepositoryWorkspaceCompilationOverrides.fromMap,
      ),
    );
  }
}
