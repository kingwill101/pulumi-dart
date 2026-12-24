// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_config_response.dart';
import 'google_devtools_cloudbuild_v2_git_hub_enterprise_config_response.dart';
import 'google_devtools_cloudbuild_v2_git_lab_config_response.dart';
import 'installation_state_response.dart';

/// Result data returned by getConnection.
class const GetConnectionResult({
  /// Allows clients to store small amounts of arbitrary data.
  final Map<String, String>? annotations,

  /// Server assigned timestamp for when the connection was created.
  final String? createTime,

  /// If disabled is set to true, functionality is disabled for this connection. Repository based API methods and webhooks processing for repositories in this connection will be disabled.
  final bool? disabled,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// Configuration for connections to github.com.
  final GitHubConfigResponse? githubConfig,

  /// Configuration for connections to an instance of GitHub Enterprise.
  final GoogleDevtoolsCloudbuildV2GitHubEnterpriseConfigResponse?
  githubEnterpriseConfig,

  /// Configuration for connections to gitlab.com or an instance of GitLab Enterprise.
  final GoogleDevtoolsCloudbuildV2GitLabConfigResponse? gitlabConfig,

  /// Installation state of the Connection.
  final InstallationStateResponse? installationState,

  /// Immutable. The resource name of the connection, in the format `projects/{project}/locations/{location}/connections/{connection_id}`.
  final String? name,

  /// Set to true when the connection is being set up or updated in the background.
  final bool? reconciling,

  /// Server assigned timestamp for when the connection was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'disabled': ?disabled,
      'etag': ?etag,
      'githubConfig': ?githubConfig?.toMap(),
      'githubEnterpriseConfig': ?githubEnterpriseConfig?.toMap(),
      'gitlabConfig': ?gitlabConfig?.toMap(),
      'installationState': ?installationState?.toMap(),
      'name': ?name,
      'reconciling': ?reconciling,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      githubConfig: pulumi.decodeNullableObject(
        map['githubConfig'],
        GitHubConfigResponse.fromMap,
      ),
      githubEnterpriseConfig: pulumi.decodeNullableObject(
        map['githubEnterpriseConfig'],
        GoogleDevtoolsCloudbuildV2GitHubEnterpriseConfigResponse.fromMap,
      ),
      gitlabConfig: pulumi.decodeNullableObject(
        map['gitlabConfig'],
        GoogleDevtoolsCloudbuildV2GitLabConfigResponse.fromMap,
      ),
      installationState: pulumi.decodeNullableObject(
        map['installationState'],
        InstallationStateResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
