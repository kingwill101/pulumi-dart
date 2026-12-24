// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_github_enterprise_config_service_directory_config.dart';

class const ConnectionGithubEnterpriseConfig({
  /// Optional. ID of the GitHub App created from the manifest.
  final pulumi.Input<String?>? appId,

  /// Optional. ID of the installation of the GitHub App.
  final pulumi.Input<String?>? appInstallationId,

  /// (Output)
  /// Output only. The URL-friendly name of the GitHub App.
  final pulumi.Input<String?>? appSlug,

  /// Required. The URI of the GitHub Enterprise host this connection is for.
  required final pulumi.Input<String> hostUri,

  /// (Output)
  /// Output only. The URI to navigate to in order to manage the installation associated
  /// with this GitHubEnterpriseConfig.
  final pulumi.Input<String?>? installationUri,

  /// Optional. SecretManager resource containing the private key of the GitHub App,
  /// formatted as `projects/*/secrets/*/versions/*`.
  final pulumi.Input<String?>? privateKeySecretVersion,

  /// (Output)
  /// Output only. GitHub Enterprise version installed at the host_uri.
  final pulumi.Input<String?>? serverVersion,

  /// ServiceDirectoryConfig represents Service Directory configuration for a
  /// connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionGithubEnterpriseConfigServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// Optional. SSL certificate to use for requests to GitHub Enterprise.
  final pulumi.Input<String?>? sslCaCertificate,

  /// Optional. SecretManager resource containing the webhook secret of the GitHub App,
  /// formatted as `projects/*/secrets/*/versions/*`.
  final pulumi.Input<String?>? webhookSecretSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'appInstallationId': ?appInstallationId,
      'appSlug': ?appSlug,
      'hostUri': hostUri,
      'installationUri': ?installationUri,
      'privateKeySecretVersion': ?privateKeySecretVersion,
      'serverVersion': ?serverVersion,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionGithubEnterpriseConfigServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'sslCaCertificate': ?sslCaCertificate,
      'webhookSecretSecretVersion': ?webhookSecretSecretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      appInstallationId: pulumi.decodeOptionalInput(
        map['appInstallationId'],
        pulumi.decodeString,
      ),
      appSlug: pulumi.decodeOptionalInput(map['appSlug'], pulumi.decodeString),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      installationUri: pulumi.decodeOptionalInput(
        map['installationUri'],
        pulumi.decodeString,
      ),
      privateKeySecretVersion: pulumi.decodeOptionalInput(
        map['privateKeySecretVersion'],
        pulumi.decodeString,
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ConnectionGithubEnterpriseConfigServiceDirectoryConfig.fromMap,
      ),
      sslCaCertificate: pulumi.decodeOptionalInput(
        map['sslCaCertificate'],
        pulumi.decodeString,
      ),
      webhookSecretSecretVersion: pulumi.decodeOptionalInput(
        map['webhookSecretSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
