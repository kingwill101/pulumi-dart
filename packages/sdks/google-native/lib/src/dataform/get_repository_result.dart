// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_remote_settings_response.dart';
import 'workspace_compilation_overrides_response.dart';

/// Result data returned by getRepository.
class const GetRepositoryResult({
  /// Optional. The repository's user-friendly name.
  final String? displayName,

  /// Optional. If set, configures this repository to be linked to a Git remote.
  final GitRemoteSettingsResponse? gitRemoteSettings,

  /// Optional. Repository user labels.
  final Map<String, String>? labels,

  /// The repository's name.
  final String? name,

  /// Optional. The name of the Secret Manager secret version to be used to interpolate variables into the .npmrc file for package installation operations. Must be in the format `projects/*/secrets/*/versions/*`. The file itself must be in a JSON format.
  final String? npmrcEnvironmentVariablesSecretVersion,

  /// Optional. The service account to run workflow invocations under.
  final String? serviceAccount,

  /// Optional. Input only. If set to true, the authenticated user will be granted the roles/dataform.admin role on the created repository. To modify access to the created repository later apply setIamPolicy from https://cloud.google.com/dataform/reference/rest#rest-resource:-v1beta1.projects.locations.repositories
  final bool? setAuthenticatedUserAdmin,

  /// Optional. If set, fields of `workspace_compilation_overrides` override the default compilation settings that are specified in dataform.json when creating workspace-scoped compilation results. See documentation for `WorkspaceCompilationOverrides` for more information.
  final WorkspaceCompilationOverridesResponse? workspaceCompilationOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'gitRemoteSettings': ?gitRemoteSettings?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'npmrcEnvironmentVariablesSecretVersion':
          ?npmrcEnvironmentVariablesSecretVersion,
      'serviceAccount': ?serviceAccount,
      'setAuthenticatedUserAdmin': ?setAuthenticatedUserAdmin,
      'workspaceCompilationOverrides': ?workspaceCompilationOverrides?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      gitRemoteSettings: pulumi.decodeNullableObject(
        map['gitRemoteSettings'],
        GitRemoteSettingsResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      npmrcEnvironmentVariablesSecretVersion: pulumi.decodeOptional(
        map['npmrcEnvironmentVariablesSecretVersion'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      setAuthenticatedUserAdmin: pulumi.decodeOptional(
        map['setAuthenticatedUserAdmin'],
        pulumi.decodeBool,
      ),
      workspaceCompilationOverrides: pulumi.decodeNullableObject(
        map['workspaceCompilationOverrides'],
        WorkspaceCompilationOverridesResponse.fromMap,
      ),
    );
  }
}
