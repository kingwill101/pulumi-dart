// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_config.dart';
import 'google_devtools_cloudbuild_v2_git_hub_enterprise_config.dart';
import 'google_devtools_cloudbuild_v2_git_lab_config.dart';

/// {@template pulumi_cloudbuild_v2_connection_args_doc}
/// The set of arguments for Connection.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v2_connection_args_doc}
class const ConnectionArgs({
  /// Allows clients to store small amounts of arbitrary data.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Required. The ID to use for the Connection, which will become the final component of the Connection's resource name. Names must be unique per-project per-location. Allows alphanumeric characters and any of -._~%!$&'()*+,;=@.
  required final pulumi.Input<String> connectionId,

  /// If disabled is set to true, functionality is disabled for this connection. Repository based API methods and webhooks processing for repositories in this connection will be disabled.
  final pulumi.Input<bool?>? disabled,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Configuration for connections to github.com.
  final pulumi.Input<GitHubConfig?>? githubConfig,

  /// Configuration for connections to an instance of GitHub Enterprise.
  final pulumi.Input<GoogleDevtoolsCloudbuildV2GitHubEnterpriseConfig?>?
  githubEnterpriseConfig,

  /// Configuration for connections to gitlab.com or an instance of GitLab Enterprise.
  final pulumi.Input<GoogleDevtoolsCloudbuildV2GitLabConfig?>? gitlabConfig,
  final pulumi.Input<String?>? location,

  /// Immutable. The resource name of the connection, in the format `projects/{project}/locations/{location}/connections/{connection_id}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'connectionId': connectionId,
      'disabled': ?disabled,
      'etag': ?etag,
      'githubConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubConfig,
            Map<String, dynamic>
          >(githubConfig, (value) => value.toMap()),
      'githubEnterpriseConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsCloudbuildV2GitHubEnterpriseConfig,
            Map<String, dynamic>
          >(githubEnterpriseConfig, (value) => value.toMap()),
      'gitlabConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsCloudbuildV2GitLabConfig,
            Map<String, dynamic>
          >(gitlabConfig, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      githubConfig: pulumi.decodeOptionalObjectInput(
        map['githubConfig'],
        GitHubConfig.fromMap,
      ),
      githubEnterpriseConfig: pulumi.decodeOptionalObjectInput(
        map['githubEnterpriseConfig'],
        GoogleDevtoolsCloudbuildV2GitHubEnterpriseConfig.fromMap,
      ),
      gitlabConfig: pulumi.decodeOptionalObjectInput(
        map['gitlabConfig'],
        GoogleDevtoolsCloudbuildV2GitLabConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
