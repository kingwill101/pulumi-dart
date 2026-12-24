// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_connector_custom_oauth_config_service_directory_config.dart';

class const AccountConnectorCustomOauthConfig({
  /// The OAuth2 authrization server URL.
  required final pulumi.Input<String> authUri,

  /// The client ID of the OAuth application.
  required final pulumi.Input<String> clientId,

  /// Input only. The client secret of the OAuth application.
  /// It will be provided as plain text, but encrypted and stored in developer
  /// connect. As INPUT_ONLY field, it will not be included in the output.
  required final pulumi.Input<String> clientSecret,

  /// The host URI of the OAuth application.
  required final pulumi.Input<String> hostUri,

  /// Disable PKCE for this OAuth config. PKCE is enabled by default.
  final pulumi.Input<bool?>? pkceDisabled,

  /// The type of the SCM provider.
  /// Possible values:
  /// SCM_PROVIDER_UNKNOWN
  /// GITHUB_ENTERPRISE
  /// GITLAB_ENTERPRISE
  /// BITBUCKET_DATA_CENTER
  required final pulumi.Input<String> scmProvider,

  /// The scopes to be requested during OAuth.
  required final pulumi.Input<List<String>> scopes,

  /// (Output)
  /// SCM server version installed at the host URI.
  final pulumi.Input<String?>? serverVersion,

  /// ServiceDirectoryConfig represents Service Directory configuration for a
  /// connection.
  /// Structure is documented below.
  final pulumi.Input<AccountConnectorCustomOauthConfigServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// SSL certificate to use for requests to a private service.
  final pulumi.Input<String?>? sslCaCertificate,

  /// The OAuth2 token request URL.
  required final pulumi.Input<String> tokenUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authUri': authUri,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'hostUri': hostUri,
      'pkceDisabled': ?pkceDisabled,
      'scmProvider': scmProvider,
      'scopes': scopes,
      'serverVersion': ?serverVersion,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AccountConnectorCustomOauthConfigServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'sslCaCertificate': ?sslCaCertificate,
      'tokenUri': tokenUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authUri: pulumi.decodeInput(map['authUri'], pulumi.decodeString),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      pkceDisabled: pulumi.decodeOptionalInput(
        map['pkceDisabled'],
        pulumi.decodeBool,
      ),
      scmProvider: pulumi.decodeInput(map['scmProvider'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        AccountConnectorCustomOauthConfigServiceDirectoryConfig.fromMap,
      ),
      sslCaCertificate: pulumi.decodeOptionalInput(
        map['sslCaCertificate'],
        pulumi.decodeString,
      ),
      tokenUri: pulumi.decodeInput(map['tokenUri'], pulumi.decodeString),
    );
  }
}
