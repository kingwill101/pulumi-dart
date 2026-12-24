// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultScimConfigAuthentication({
  /// URL used to generate the auth code used during token generation.
  required final pulumi.Input<String> authorizationUrl,

  /// Client ID used to authenticate when generating a token for authenticating with the remote SCIM service.
  required final pulumi.Input<String> clientId,

  /// Secret used to authenticate when generating a token for authenticating with the remove SCIM service.
  required final pulumi.Input<String> clientSecret,

  /// Password used to authenticate with the remote SCIM service.
  required final pulumi.Input<String> password,

  /// The authentication scheme to use when making SCIM requests to this application.
  /// Available values: "httpbasic", "oauthbearertoken", "oauth2", "access*service*token".
  required final pulumi.Input<String> scheme,

  /// The authorization scopes to request when generating the token used to authenticate with the remove SCIM service.
  required final pulumi.Input<List<String>> scopes,

  /// Token used to authenticate with the remote SCIM service.
  required final pulumi.Input<String> token,

  /// URL used to generate the token used to authenticate with the remote SCIM service.
  required final pulumi.Input<String> tokenUrl,

  /// User name used to authenticate with the remote SCIM service.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationUrl': authorizationUrl,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'password': password,
      'scheme': scheme,
      'scopes': scopes,
      'token': token,
      'tokenUrl': tokenUrl,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationUrl: pulumi.decodeInput(
        map['authorizationUrl'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
      tokenUrl: pulumi.decodeInput(map['tokenUrl'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
