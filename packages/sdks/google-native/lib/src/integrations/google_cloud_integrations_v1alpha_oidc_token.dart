// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OIDC Token
class const GoogleCloudIntegrationsV1alphaOidcToken({
  /// Audience to be used when generating OIDC token. The audience claim identifies the recipients that the JWT is intended for.
  final pulumi.Input<String?>? audience,

  /// The service account email to be used as the identity for the token.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// ID token obtained for the service account
  final pulumi.Input<String?>? token,

  /// The approximate time until the token retrieved is valid.
  final pulumi.Input<String?>? tokenExpireTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'serviceAccountEmail': ?serviceAccountEmail,
      'token': ?token,
      'tokenExpireTime': ?tokenExpireTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
      tokenExpireTime: pulumi.decodeOptionalInput(
        map['tokenExpireTime'],
        pulumi.decodeString,
      ),
    );
  }
}
