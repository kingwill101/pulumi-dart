// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_cloudbuild_v2_service_directory_config.dart';

/// Configuration for connections to an instance of GitHub Enterprise.
class const GoogleDevtoolsCloudbuildV2GitHubEnterpriseConfig({
  /// API Key used for authentication of webhook events.
  required final pulumi.Input<String> apiKey,

  /// Id of the GitHub App created from the manifest.
  final pulumi.Input<String?>? appId,

  /// ID of the installation of the GitHub App.
  final pulumi.Input<String?>? appInstallationId,

  /// The URL-friendly name of the GitHub App.
  final pulumi.Input<String?>? appSlug,

  /// The URI of the GitHub Enterprise host this connection is for.
  required final pulumi.Input<String> hostUri,

  /// SecretManager resource containing the private key of the GitHub App, formatted as `projects/*/secrets/*/versions/*`.
  final pulumi.Input<String?>? privateKeySecretVersion,

  /// Configuration for using Service Directory to privately connect to a GitHub Enterprise server. This should only be set if the GitHub Enterprise server is hosted on-premises and not reachable by public internet. If this field is left empty, calls to the GitHub Enterprise server will be made over the public internet.
  final pulumi.Input<GoogleDevtoolsCloudbuildV2ServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// SSL certificate to use for requests to GitHub Enterprise.
  final pulumi.Input<String?>? sslCa,

  /// SecretManager resource containing the webhook secret of the GitHub App, formatted as `projects/*/secrets/*/versions/*`.
  final pulumi.Input<String?>? webhookSecretSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'appId': ?appId,
      'appInstallationId': ?appInstallationId,
      'appSlug': ?appSlug,
      'hostUri': hostUri,
      'privateKeySecretVersion': ?privateKeySecretVersion,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsCloudbuildV2ServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'sslCa': ?sslCa,
      'webhookSecretSecretVersion': ?webhookSecretSecretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      appInstallationId: pulumi.decodeOptionalInput(
        map['appInstallationId'],
        pulumi.decodeString,
      ),
      appSlug: pulumi.decodeOptionalInput(map['appSlug'], pulumi.decodeString),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      privateKeySecretVersion: pulumi.decodeOptionalInput(
        map['privateKeySecretVersion'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        GoogleDevtoolsCloudbuildV2ServiceDirectoryConfig.fromMap,
      ),
      sslCa: pulumi.decodeOptionalInput(map['sslCa'], pulumi.decodeString),
      webhookSecretSecretVersion: pulumi.decodeOptionalInput(
        map['webhookSecretSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
