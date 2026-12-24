// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessApplicationScimConfigAuthentication({
  /// URL used to generate the auth code used during token generation.
  final pulumi.Input<String?>? authorizationUrl,

  /// Client ID used to authenticate when generating a token for authenticating with the remote SCIM service.
  final pulumi.Input<String?>? clientId,

  /// Secret used to authenticate when generating a token for authenticating with the remove SCIM service.
  final pulumi.Input<String?>? clientSecret,

  /// Password used to authenticate with the remote SCIM service.
  final pulumi.Input<String?>? password,

  /// The authentication scheme to use when making SCIM requests to this application.
  /// Available values: "httpbasic", "oauthbearertoken", "oauth2", "access*service*token".
  required final pulumi.Input<String> scheme,

  /// The authorization scopes to request when generating the token used to authenticate with the remove SCIM service.
  final pulumi.Input<List<String>?>? scopes,

  /// Token used to authenticate with the remote SCIM service.
  final pulumi.Input<String?>? token,

  /// URL used to generate the token used to authenticate with the remote SCIM service.
  final pulumi.Input<String?>? tokenUrl,

  /// User name used to authenticate with the remote SCIM service.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationUrl': ?authorizationUrl,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'password': ?password,
      'scheme': scheme,
      'scopes': ?scopes,
      'token': ?token,
      'tokenUrl': ?tokenUrl,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationUrl: pulumi.decodeOptionalInput(
        map['authorizationUrl'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
      tokenUrl: pulumi.decodeOptionalInput(
        map['tokenUrl'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
