// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_http_config_basic_authentication.dart';
import 'connection_http_config_bearer_token_authentication.dart';
import 'connection_http_config_service_directory_config.dart';

class const ConnectionHttpConfig({
  /// Basic authentication with username and password.
  /// Structure is documented below.
  final pulumi.Input<ConnectionHttpConfigBasicAuthentication?>?
  basicAuthentication,

  /// Bearer token authentication with a token.
  /// Structure is documented below.
  final pulumi.Input<ConnectionHttpConfigBearerTokenAuthentication?>?
  bearerTokenAuthentication,

  /// The service provider's https endpoint.
  required final pulumi.Input<String> hostUri,

  /// ServiceDirectoryConfig represents Service Directory configuration for a
  /// connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionHttpConfigServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// The SSL certificate to use for requests to the HTTP service provider.
  final pulumi.Input<String?>? sslCaCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionHttpConfigBasicAuthentication,
            Map<String, dynamic>
          >(basicAuthentication, (value) => value.toMap()),
      'bearerTokenAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionHttpConfigBearerTokenAuthentication,
            Map<String, dynamic>
          >(bearerTokenAuthentication, (value) => value.toMap()),
      'hostUri': hostUri,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionHttpConfigServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'sslCaCertificate': ?sslCaCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuthentication: pulumi.decodeOptionalObjectInput(
        map['basicAuthentication'],
        ConnectionHttpConfigBasicAuthentication.fromMap,
      ),
      bearerTokenAuthentication: pulumi.decodeOptionalObjectInput(
        map['bearerTokenAuthentication'],
        ConnectionHttpConfigBearerTokenAuthentication.fromMap,
      ),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ConnectionHttpConfigServiceDirectoryConfig.fromMap,
      ),
      sslCaCertificate: pulumi.decodeOptionalInput(
        map['sslCaCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
