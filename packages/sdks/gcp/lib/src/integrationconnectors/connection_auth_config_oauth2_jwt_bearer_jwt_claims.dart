// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionAuthConfigOauth2JwtBearerJwtClaims({
  /// Value for the "aud" claim.
  ///
  /// &lt;a name="nestedAuthConfigOauth2ClientCredentials"&gt;&lt;/a&gt;The `oauth2ClientCredentials` block supports:
  final pulumi.Input<String?>? audience,

  /// Value for the "iss" claim.
  final pulumi.Input<String?>? issuer,

  /// Value for the "sub" claim.
  final pulumi.Input<String?>? subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'issuer': ?issuer,
      'subject': ?subject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
    );
  }
}
