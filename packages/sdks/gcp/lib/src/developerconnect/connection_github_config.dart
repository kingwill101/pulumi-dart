// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_github_config_authorizer_credential.dart';

class const ConnectionGithubConfig({
  /// Optional. GitHub App installation id.
  final pulumi.Input<String?>? appInstallationId,

  /// Represents an OAuth token of the account that authorized the Connection,
  /// and associated metadata.
  /// Structure is documented below.
  final pulumi.Input<ConnectionGithubConfigAuthorizerCredential?>?
  authorizerCredential,

  /// Required. Immutable. The GitHub Application that was installed to the GitHub user or
  /// organization.
  /// Possible values:
  /// GIT_HUB_APP_UNSPECIFIED
  /// DEVELOPER_CONNECT
  /// FIREBASE
  required final pulumi.Input<String> githubApp,

  /// (Output)
  /// Output only. The URI to navigate to in order to manage the installation associated
  /// with this GitHubConfig.
  final pulumi.Input<String?>? installationUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInstallationId': ?appInstallationId,
      'authorizerCredential':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionGithubConfigAuthorizerCredential,
            Map<String, dynamic>
          >(authorizerCredential, (value) => value.toMap()),
      'githubApp': githubApp,
      'installationUri': ?installationUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInstallationId: pulumi.decodeOptionalInput(
        map['appInstallationId'],
        pulumi.decodeString,
      ),
      authorizerCredential: pulumi.decodeOptionalObjectInput(
        map['authorizerCredential'],
        ConnectionGithubConfigAuthorizerCredential.fromMap,
      ),
      githubApp: pulumi.decodeInput(map['githubApp'], pulumi.decodeString),
      installationUri: pulumi.decodeOptionalInput(
        map['installationUri'],
        pulumi.decodeString,
      ),
    );
  }
}
