// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_cloudbuild_v2_service_directory_config_response.dart';
import 'user_credential_response.dart';

/// Configuration for connections to gitlab.com or an instance of GitLab Enterprise.
class const GoogleDevtoolsCloudbuildV2GitLabConfigResponse({
  /// A GitLab personal access token with the `api` scope access.
  required final pulumi.Input<UserCredentialResponse> authorizerCredential,

  /// The URI of the GitLab Enterprise host this connection is for. If not specified, the default value is https://gitlab.com.
  required final pulumi.Input<String> hostUri,

  /// A GitLab personal access token with the minimum `read_api` scope access.
  required final pulumi.Input<UserCredentialResponse> readAuthorizerCredential,

  /// Version of the GitLab Enterprise server running on the `host_uri`.
  required final pulumi.Input<String> serverVersion,

  /// Configuration for using Service Directory to privately connect to a GitLab Enterprise server. This should only be set if the GitLab Enterprise server is hosted on-premises and not reachable by public internet. If this field is left empty, calls to the GitLab Enterprise server will be made over the public internet.
  required final pulumi.Input<
    GoogleDevtoolsCloudbuildV2ServiceDirectoryConfigResponse
  >
  serviceDirectoryConfig,

  /// SSL certificate to use for requests to GitLab Enterprise.
  required final pulumi.Input<String> sslCa,

  /// Immutable. SecretManager resource containing the webhook secret of a GitLab Enterprise project, formatted as `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> webhookSecretSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerCredential':
          pulumi.Input.mapInputValue<
            UserCredentialResponse,
            Map<String, dynamic>
          >(authorizerCredential, (value) => value.toMap()),
      'hostUri': hostUri,
      'readAuthorizerCredential':
          pulumi.Input.mapInputValue<
            UserCredentialResponse,
            Map<String, dynamic>
          >(readAuthorizerCredential, (value) => value.toMap()),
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
      authorizerCredential: pulumi.decodeObjectInput(
        map['authorizerCredential'],
        UserCredentialResponse.fromMap,
      ),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      readAuthorizerCredential: pulumi.decodeObjectInput(
        map['readAuthorizerCredential'],
        UserCredentialResponse.fromMap,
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
