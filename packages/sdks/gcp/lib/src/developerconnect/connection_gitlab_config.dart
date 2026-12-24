// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_gitlab_config_authorizer_credential.dart';
import 'connection_gitlab_config_read_authorizer_credential.dart';

class const ConnectionGitlabConfig({
  /// Represents a personal access token that authorized the Connection,
  /// and associated metadata.
  /// Structure is documented below.
  required final pulumi.Input<ConnectionGitlabConfigAuthorizerCredential>
  authorizerCredential,

  /// Represents a personal access token that authorized the Connection,
  /// and associated metadata.
  /// Structure is documented below.
  required final pulumi.Input<ConnectionGitlabConfigReadAuthorizerCredential>
  readAuthorizerCredential,

  /// Required. Immutable. SecretManager resource containing the webhook secret of a GitLab project,
  /// formatted as `projects/*/secrets/*/versions/*`. This is used to validate
  /// webhooks.
  required final pulumi.Input<String> webhookSecretSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionGitlabConfigAuthorizerCredential,
            Map<String, dynamic>
          >(authorizerCredential, (value) => value.toMap()),
      'readAuthorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionGitlabConfigReadAuthorizerCredential,
            Map<String, dynamic>
          >(readAuthorizerCredential, (value) => value.toMap()),
      'webhookSecretSecretVersion': webhookSecretSecretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizerCredential: pulumi.decodeObjectInput(
        map['authorizerCredential'],
        ConnectionGitlabConfigAuthorizerCredential.fromMap,
      ),
      readAuthorizerCredential: pulumi.decodeObjectInput(
        map['readAuthorizerCredential'],
        ConnectionGitlabConfigReadAuthorizerCredential.fromMap,
      ),
      webhookSecretSecretVersion: pulumi.decodeInput(
        map['webhookSecretSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
