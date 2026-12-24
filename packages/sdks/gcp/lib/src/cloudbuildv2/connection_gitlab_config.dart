// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_gitlab_config_authorizer_credential.dart';
import 'connection_gitlab_config_read_authorizer_credential.dart';
import 'connection_gitlab_config_service_directory_config.dart';

class const ConnectionGitlabConfig({
  /// Required. A GitLab personal access token with the `api` scope access.
  /// Structure is documented below.
  required final pulumi.Input<ConnectionGitlabConfigAuthorizerCredential>
  authorizerCredential,

  /// The URI of the GitLab Enterprise host this connection is for. If not specified, the default value is https://gitlab.com.
  final pulumi.Input<String?>? hostUri,

  /// Required. A GitLab personal access token with the minimum `readApi` scope access.
  /// Structure is documented below.
  required final pulumi.Input<ConnectionGitlabConfigReadAuthorizerCredential>
  readAuthorizerCredential,

  /// (Output)
  /// Output only. Version of the GitLab Enterprise server running on the `hostUri`.
  final pulumi.Input<String?>? serverVersion,

  /// Configuration for using Service Directory to privately connect to a GitLab Enterprise server. This should only be set if the GitLab Enterprise server is hosted on-premises and not reachable by public internet. If this field is left empty, calls to the GitLab Enterprise server will be made over the public internet.
  /// Structure is documented below.
  final pulumi.Input<ConnectionGitlabConfigServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// SSL certificate to use for requests to GitLab Enterprise.
  final pulumi.Input<String?>? sslCa,

  /// Required. Immutable. SecretManager resource containing the webhook secret of a GitLab Enterprise project, formatted as `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> webhookSecretSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionGitlabConfigAuthorizerCredential,
            Map<String, dynamic>
          >(authorizerCredential, (value) => value.toMap()),
      'hostUri': ?hostUri,
      'readAuthorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionGitlabConfigReadAuthorizerCredential,
            Map<String, dynamic>
          >(readAuthorizerCredential, (value) => value.toMap()),
      'serverVersion': ?serverVersion,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionGitlabConfigServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'sslCa': ?sslCa,
      'webhookSecretSecretVersion': webhookSecretSecretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizerCredential: pulumi.decodeObjectInput(
        map['authorizerCredential'],
        ConnectionGitlabConfigAuthorizerCredential.fromMap,
      ),
      hostUri: pulumi.decodeOptionalInput(map['hostUri'], pulumi.decodeString),
      readAuthorizerCredential: pulumi.decodeObjectInput(
        map['readAuthorizerCredential'],
        ConnectionGitlabConfigReadAuthorizerCredential.fromMap,
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ConnectionGitlabConfigServiceDirectoryConfig.fromMap,
      ),
      sslCa: pulumi.decodeOptionalInput(map['sslCa'], pulumi.decodeString),
      webhookSecretSecretVersion: pulumi.decodeInput(
        map['webhookSecretSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
