// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_gitlab_enterprise_config_authorizer_credential.dart';
import 'connection_gitlab_enterprise_config_read_authorizer_credential.dart';
import 'connection_gitlab_enterprise_config_service_directory_config.dart';

class const ConnectionGitlabEnterpriseConfig({
  /// Represents a personal access token that authorized the Connection,
  /// and associated metadata.
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionGitlabEnterpriseConfigAuthorizerCredential
  >
  authorizerCredential,

  /// Required. The URI of the GitLab Enterprise host this connection is for.
  required final pulumi.Input<String> hostUri,

  /// Represents a personal access token that authorized the Connection,
  /// and associated metadata.
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionGitlabEnterpriseConfigReadAuthorizerCredential
  >
  readAuthorizerCredential,

  /// (Output)
  /// Output only. Version of the GitLab Enterprise server running on the `hostUri`.
  final pulumi.Input<String?>? serverVersion,

  /// ServiceDirectoryConfig represents Service Directory configuration for a
  /// connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionGitlabEnterpriseConfigServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// Optional. SSL Certificate Authority certificate to use for requests to GitLab
  /// Enterprise instance.
  final pulumi.Input<String?>? sslCaCertificate,

  /// Required. Immutable. SecretManager resource containing the webhook secret of a GitLab project,
  /// formatted as `projects/*/secrets/*/versions/*`. This is used to validate
  /// webhooks.
  required final pulumi.Input<String> webhookSecretSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionGitlabEnterpriseConfigAuthorizerCredential,
            Map<String, dynamic>
          >(authorizerCredential, (value) => value.toMap()),
      'hostUri': hostUri,
      'readAuthorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionGitlabEnterpriseConfigReadAuthorizerCredential,
            Map<String, dynamic>
          >(readAuthorizerCredential, (value) => value.toMap()),
      'serverVersion': ?serverVersion,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionGitlabEnterpriseConfigServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'sslCaCertificate': ?sslCaCertificate,
      'webhookSecretSecretVersion': webhookSecretSecretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizerCredential: pulumi.decodeObjectInput(
        map['authorizerCredential'],
        ConnectionGitlabEnterpriseConfigAuthorizerCredential.fromMap,
      ),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      readAuthorizerCredential: pulumi.decodeObjectInput(
        map['readAuthorizerCredential'],
        ConnectionGitlabEnterpriseConfigReadAuthorizerCredential.fromMap,
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ConnectionGitlabEnterpriseConfigServiceDirectoryConfig.fromMap,
      ),
      sslCaCertificate: pulumi.decodeOptionalInput(
        map['sslCaCertificate'],
        pulumi.decodeString,
      ),
      webhookSecretSecretVersion: pulumi.decodeInput(
        map['webhookSecretSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
