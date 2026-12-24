// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_bitbucket_data_center_config_authorizer_credential.dart';
import 'connection_bitbucket_data_center_config_read_authorizer_credential.dart';
import 'connection_bitbucket_data_center_config_service_directory_config.dart';

class const ConnectionBitbucketDataCenterConfig({
  /// Represents a personal access token that authorized the Connection,
  /// and associated metadata.
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionBitbucketDataCenterConfigAuthorizerCredential
  >
  authorizerCredential,

  /// Required. The URI of the Bitbucket Data Center host this connection is for.
  required final pulumi.Input<String> hostUri,

  /// Represents a personal access token that authorized the Connection,
  /// and associated metadata.
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionBitbucketDataCenterConfigReadAuthorizerCredential
  >
  readAuthorizerCredential,

  /// (Output)
  /// Output only. Version of the Bitbucket Data Center server running on the `hostUri`.
  final pulumi.Input<String?>? serverVersion,

  /// ServiceDirectoryConfig represents Service Directory configuration for a
  /// connection.
  /// Structure is documented below.
  final pulumi.Input<
    ConnectionBitbucketDataCenterConfigServiceDirectoryConfig?
  >?
  serviceDirectoryConfig,

  /// Optional. SSL certificate authority to trust when making requests to Bitbucket Data
  /// Center.
  final pulumi.Input<String?>? sslCaCertificate,

  /// Required. Immutable. SecretManager resource containing the webhook secret used to verify webhook
  /// events, formatted as `projects/*/secrets/*/versions/*`. This is used to
  /// validate webhooks.
  required final pulumi.Input<String> webhookSecretSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionBitbucketDataCenterConfigAuthorizerCredential,
            Map<String, dynamic>
          >(authorizerCredential, (value) => value.toMap()),
      'hostUri': hostUri,
      'readAuthorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionBitbucketDataCenterConfigReadAuthorizerCredential,
            Map<String, dynamic>
          >(readAuthorizerCredential, (value) => value.toMap()),
      'serverVersion': ?serverVersion,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionBitbucketDataCenterConfigServiceDirectoryConfig,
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
        ConnectionBitbucketDataCenterConfigAuthorizerCredential.fromMap,
      ),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      readAuthorizerCredential: pulumi.decodeObjectInput(
        map['readAuthorizerCredential'],
        ConnectionBitbucketDataCenterConfigReadAuthorizerCredential.fromMap,
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ConnectionBitbucketDataCenterConfigServiceDirectoryConfig.fromMap,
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
