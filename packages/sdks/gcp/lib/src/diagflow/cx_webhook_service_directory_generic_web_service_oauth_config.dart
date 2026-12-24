// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxWebhookServiceDirectoryGenericWebServiceOauthConfig({
  /// The client ID provided by the 3rd party platform.
  required final pulumi.Input<String> clientId,

  /// The client secret provided by the 3rd party platform.  If the
  /// `secretVersionForClientSecret` field is set, this field will be
  /// ignored.
  final pulumi.Input<String?>? clientSecret,

  /// The OAuth scopes to grant.
  final pulumi.Input<List<String>?>? scopes,

  /// The name of the SecretManager secret version resource storing the
  /// client secret. If this field is set, the `clientSecret` field will be
  /// ignored.
  /// Format: `projects/{project}/secrets/{secret}/versions/{version}`
  final pulumi.Input<String?>? secretVersionForClientSecret,

  /// The token endpoint provided by the 3rd party platform to exchange an
  /// access token.
  required final pulumi.Input<String> tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': ?clientSecret,
      'scopes': ?scopes,
      'secretVersionForClientSecret': ?secretVersionForClientSecret,
      'tokenEndpoint': tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secretVersionForClientSecret: pulumi.decodeOptionalInput(
        map['secretVersionForClientSecret'],
        pulumi.decodeString,
      ),
      tokenEndpoint: pulumi.decodeInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
