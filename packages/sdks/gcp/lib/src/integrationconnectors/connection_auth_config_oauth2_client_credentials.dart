// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_auth_config_oauth2_client_credentials_client_secret.dart';

class const ConnectionAuthConfigOauth2ClientCredentials({
  /// Secret version of Password for Authentication.
  required final pulumi.Input<String> clientId,

  /// Secret version reference containing the client secret.
  final pulumi.Input<ConnectionAuthConfigOauth2ClientCredentialsClientSecret?>?
  clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigOauth2ClientCredentialsClientSecret,
            Map<String, dynamic>
          >(clientSecret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalObjectInput(
        map['clientSecret'],
        ConnectionAuthConfigOauth2ClientCredentialsClientSecret.fromMap,
      ),
    );
  }
}
