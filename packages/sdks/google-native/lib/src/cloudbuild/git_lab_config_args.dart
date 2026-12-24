// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_lab_enterprise_config.dart';
import 'git_lab_repository_id.dart';
import 'git_lab_secrets.dart';

/// {@template pulumi_cloudbuild_v1_git_lab_config_args_doc}
/// The set of arguments for GitLabConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v1_git_lab_config_args_doc}
class const GitLabConfigArgs({
  /// Connected GitLab.com or GitLabEnterprise repositories for this config.
  final pulumi.Input<List<GitLabRepositoryId>?>? connectedRepositories,

  /// Optional. GitLabEnterprise config.
  final pulumi.Input<GitLabEnterpriseConfig?>? enterpriseConfig,

  /// Optional. The ID to use for the GitLabConfig, which will become the final component of the GitLabConfig’s resource name. gitlab_config_id must meet the following requirements: + They must contain only alphanumeric characters and dashes. + They can be 1-64 characters long. + They must begin and end with an alphanumeric character
  final pulumi.Input<String?>? gitlabConfigId,
  final pulumi.Input<String?>? location,

  /// The resource name for the config.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Secret Manager secrets needed by the config.
  required final pulumi.Input<GitLabSecrets> secrets,

  /// Username of the GitLab.com or GitLab Enterprise account Cloud Build will use.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedRepositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<GitLabRepositoryId>,
            List<Map<String, dynamic>>
          >(
            connectedRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GitLabRepositoryId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enterpriseConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GitLabEnterpriseConfig,
            Map<String, dynamic>
          >(enterpriseConfig, (value) => value.toMap()),
      'gitlabConfigId': ?gitlabConfigId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'secrets':
          pulumi.Input.mapInputValue<GitLabSecrets, Map<String, dynamic>>(
            secrets,
            (value) => value.toMap(),
          ),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedRepositories: pulumi.decodeOptionalInput(
        map['connectedRepositories'],
        (value) => pulumi.decodeObjectList(value, GitLabRepositoryId.fromMap),
      ),
      enterpriseConfig: pulumi.decodeOptionalObjectInput(
        map['enterpriseConfig'],
        GitLabEnterpriseConfig.fromMap,
      ),
      gitlabConfigId: pulumi.decodeOptionalInput(
        map['gitlabConfigId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secrets: pulumi.decodeObjectInput(map['secrets'], GitLabSecrets.fromMap),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
