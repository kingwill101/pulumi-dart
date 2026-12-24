// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_bitbucket_cloud_config_authorizer_credential.dart';
import 'connection_bitbucket_cloud_config_read_authorizer_credential.dart';

class const ConnectionBitbucketCloudConfig({
  /// Represents a personal access token that authorized the Connection,
  /// and associated metadata.
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionBitbucketCloudConfigAuthorizerCredential
  >
  authorizerCredential,

  /// Represents a personal access token that authorized the Connection,
  /// and associated metadata.
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionBitbucketCloudConfigReadAuthorizerCredential
  >
  readAuthorizerCredential,

  /// Required. Immutable. SecretManager resource containing the webhook secret used to verify webhook
  /// events, formatted as `projects/*/secrets/*/versions/*`. This is used to
  /// validate and create webhooks.
  required final pulumi.Input<String> webhookSecretSecretVersion,

  /// Required. The Bitbucket Cloud Workspace ID to be connected to Google Cloud Platform.
  required final pulumi.Input<String> workspace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionBitbucketCloudConfigAuthorizerCredential,
            Map<String, dynamic>
          >(authorizerCredential, (value) => value.toMap()),
      'readAuthorizerCredential':
          pulumi.Input.mapInputValue<
            ConnectionBitbucketCloudConfigReadAuthorizerCredential,
            Map<String, dynamic>
          >(readAuthorizerCredential, (value) => value.toMap()),
      'webhookSecretSecretVersion': webhookSecretSecretVersion,
      'workspace': workspace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizerCredential: pulumi.decodeObjectInput(
        map['authorizerCredential'],
        ConnectionBitbucketCloudConfigAuthorizerCredential.fromMap,
      ),
      readAuthorizerCredential: pulumi.decodeObjectInput(
        map['readAuthorizerCredential'],
        ConnectionBitbucketCloudConfigReadAuthorizerCredential.fromMap,
      ),
      webhookSecretSecretVersion: pulumi.decodeInput(
        map['webhookSecretSecretVersion'],
        pulumi.decodeString,
      ),
      workspace: pulumi.decodeInput(map['workspace'], pulumi.decodeString),
    );
  }
}
