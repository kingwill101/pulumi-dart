// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_cloudbuild_v2_service_directory_config_response.dart';

/// Configuration for connections to an instance of GitHub Enterprise.
class const GoogleDevtoolsCloudbuildV2GitHubEnterpriseConfigResponse({
  /// API Key used for authentication of webhook events.
  required final pulumi.Input<String> apiKey,

  /// Id of the GitHub App created from the manifest.
  required final pulumi.Input<String> appId,

  /// ID of the installation of the GitHub App.
  required final pulumi.Input<String> appInstallationId,

  /// The URL-friendly name of the GitHub App.
  required final pulumi.Input<String> appSlug,

  /// The URI of the GitHub Enterprise host this connection is for.
  required final pulumi.Input<String> hostUri,

  /// SecretManager resource containing the private key of the GitHub App, formatted as `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> privateKeySecretVersion,

  /// GitHub Enterprise version installed at the host_uri.
  required final pulumi.Input<String> serverVersion,

  /// Configuration for using Service Directory to privately connect to a GitHub Enterprise server. This should only be set if the GitHub Enterprise server is hosted on-premises and not reachable by public internet. If this field is left empty, calls to the GitHub Enterprise server will be made over the public internet.
  required final pulumi.Input<
    GoogleDevtoolsCloudbuildV2ServiceDirectoryConfigResponse
  >
  serviceDirectoryConfig,

  /// SSL certificate to use for requests to GitHub Enterprise.
  required final pulumi.Input<String> sslCa,

  /// SecretManager resource containing the webhook secret of the GitHub App, formatted as `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> webhookSecretSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'appId': appId,
      'appInstallationId': appInstallationId,
      'appSlug': appSlug,
      'hostUri': hostUri,
      'privateKeySecretVersion': privateKeySecretVersion,
      'serverVersion': serverVersion,
      'serviceDirectoryConfig':
          pulumi.Input.mapInputValue<
            GoogleDevtoolsCloudbuildV2ServiceDirectoryConfigResponse,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'sslCa': sslCa,
      'webhookSecretSecretVersion': webhookSecretSecretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appInstallationId: pulumi.decodeInput(
        map['appInstallationId'],
        pulumi.decodeString,
      ),
      appSlug: pulumi.decodeInput(map['appSlug'], pulumi.decodeString),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      privateKeySecretVersion: pulumi.decodeInput(
        map['privateKeySecretVersion'],
        pulumi.decodeString,
      ),
      serverVersion: pulumi.decodeInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeObjectInput(
        map['serviceDirectoryConfig'],
        GoogleDevtoolsCloudbuildV2ServiceDirectoryConfigResponse.fromMap,
      ),
      sslCa: pulumi.decodeInput(map['sslCa'], pulumi.decodeString),
      webhookSecretSecretVersion: pulumi.decodeInput(
        map['webhookSecretSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
