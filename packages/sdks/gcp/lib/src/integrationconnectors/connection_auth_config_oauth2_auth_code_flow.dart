// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_auth_config_oauth2_auth_code_flow_client_secret.dart';

class const ConnectionAuthConfigOauth2AuthCodeFlow({
  /// Auth URL for Authorization Code Flow.
  final pulumi.Input<String?>? authUri,

  /// Client ID for user-provided OAuth app.
  final pulumi.Input<String?>? clientId,

  /// Client secret for user-provided OAuth app.
  final pulumi.Input<ConnectionAuthConfigOauth2AuthCodeFlowClientSecret?>?
  clientSecret,

  /// Whether to enable PKCE when the user performs the auth code flow.
  final pulumi.Input<bool?>? enablePkce,

  /// Scopes the connection will request when the user performs the auth code flow.
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authUri': ?authUri,
      'clientId': ?clientId,
      'clientSecret':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigOauth2AuthCodeFlowClientSecret,
            Map<String, dynamic>
          >(clientSecret, (value) => value.toMap()),
      'enablePkce': ?enablePkce,
      'scopes': ?scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authUri: pulumi.decodeOptionalInput(map['authUri'], pulumi.decodeString),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalObjectInput(
        map['clientSecret'],
        ConnectionAuthConfigOauth2AuthCodeFlowClientSecret.fromMap,
      ),
      enablePkce: pulumi.decodeOptionalInput(
        map['enablePkce'],
        pulumi.decodeBool,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
