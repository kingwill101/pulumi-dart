// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_lab_enterprise_config_response.dart';
import 'git_lab_repository_id_response.dart';
import 'git_lab_secrets_response.dart';

/// Result data returned by getGitLabConfig.
class const GetGitLabConfigResult({
  /// Connected GitLab.com or GitLabEnterprise repositories for this config.
  final List<GitLabRepositoryIdResponse>? connectedRepositories,

  /// Time when the config was created.
  final String? createTime,

  /// Optional. GitLabEnterprise config.
  final GitLabEnterpriseConfigResponse? enterpriseConfig,

  /// The resource name for the config.
  final String? name,

  /// Secret Manager secrets needed by the config.
  final GitLabSecretsResponse? secrets,

  /// Username of the GitLab.com or GitLab Enterprise account Cloud Build will use.
  final String? username,

  /// UUID included in webhook requests. The UUID is used to look up the corresponding config.
  final String? webhookKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedRepositories': ?switch (connectedRepositories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GitLabRepositoryIdResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'enterpriseConfig': ?enterpriseConfig?.toMap(),
      'name': ?name,
      'secrets': ?secrets?.toMap(),
      'username': ?username,
      'webhookKey': ?webhookKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedRepositories: pulumi.decodeOptional(
        map['connectedRepositories'],
        (value) =>
            pulumi.decodeObjectList(value, GitLabRepositoryIdResponse.fromMap),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      enterpriseConfig: pulumi.decodeNullableObject(
        map['enterpriseConfig'],
        GitLabEnterpriseConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      secrets: pulumi.decodeNullableObject(
        map['secrets'],
        GitLabSecretsResponse.fromMap,
      ),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
      webhookKey: pulumi.decodeOptional(map['webhookKey'], pulumi.decodeString),
    );
  }
}
