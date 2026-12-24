// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_lab_enterprise_config_response.dart';
import 'git_lab_repository_id_response.dart';
import 'git_lab_secrets_response.dart';

/// GitLabConfig represents the configuration for a GitLab integration.
class const GitLabConfigResponse({
  /// Connected GitLab.com or GitLabEnterprise repositories for this config.
  required final pulumi.Input<List<GitLabRepositoryIdResponse>>
  connectedRepositories,

  /// Time when the config was created.
  required final pulumi.Input<String> createTime,

  /// Optional. GitLabEnterprise config.
  required final pulumi.Input<GitLabEnterpriseConfigResponse> enterpriseConfig,

  /// The resource name for the config.
  required final pulumi.Input<String> name,

  /// Secret Manager secrets needed by the config.
  required final pulumi.Input<GitLabSecretsResponse> secrets,

  /// Username of the GitLab.com or GitLab Enterprise account Cloud Build will use.
  required final pulumi.Input<String> username,

  /// UUID included in webhook requests. The UUID is used to look up the corresponding config.
  required final pulumi.Input<String> webhookKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedRepositories':
          pulumi.Input.mapInputValue<
            List<GitLabRepositoryIdResponse>,
            List<Map<String, dynamic>>
          >(
            connectedRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GitLabRepositoryIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': createTime,
      'enterpriseConfig':
          pulumi.Input.mapInputValue<
            GitLabEnterpriseConfigResponse,
            Map<String, dynamic>
          >(enterpriseConfig, (value) => value.toMap()),
      'name': name,
      'secrets':
          pulumi.Input.mapInputValue<
            GitLabSecretsResponse,
            Map<String, dynamic>
          >(secrets, (value) => value.toMap()),
      'username': username,
      'webhookKey': webhookKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedRepositories: pulumi.decodeInput(
        map['connectedRepositories'],
        (value) =>
            pulumi.decodeObjectList(value, GitLabRepositoryIdResponse.fromMap),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      enterpriseConfig: pulumi.decodeObjectInput(
        map['enterpriseConfig'],
        GitLabEnterpriseConfigResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secrets: pulumi.decodeObjectInput(
        map['secrets'],
        GitLabSecretsResponse.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
      webhookKey: pulumi.decodeInput(map['webhookKey'], pulumi.decodeString),
    );
  }
}
