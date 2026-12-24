// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OIDC Token
class const GoogleCloudIntegrationsV1alphaOidcTokenResponse({
  /// Audience to be used when generating OIDC token. The audience claim identifies the recipients that the JWT is intended for.
  required final pulumi.Input<String> audience,

  /// The service account email to be used as the identity for the token.
  required final pulumi.Input<String> serviceAccountEmail,

  /// ID token obtained for the service account
  required final pulumi.Input<String> token,

  /// The approximate time until the token retrieved is valid.
  required final pulumi.Input<String> tokenExpireTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': audience,
      'serviceAccountEmail': serviceAccountEmail,
      'token': token,
      'tokenExpireTime': tokenExpireTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeInput(map['audience'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
      tokenExpireTime: pulumi.decodeInput(
        map['tokenExpireTime'],
        pulumi.decodeString,
      ),
    );
  }
}
