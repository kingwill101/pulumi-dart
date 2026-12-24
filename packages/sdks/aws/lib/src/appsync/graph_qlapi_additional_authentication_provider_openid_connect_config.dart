// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GraphQLApiAdditionalAuthenticationProviderOpenidConnectConfig({
  /// Number of milliseconds a token is valid after being authenticated.
  final pulumi.Input<int?>? authTtl,

  /// Client identifier of the Relying party at the OpenID identity provider. This identifier is typically obtained when the Relying party is registered with the OpenID identity provider. You can specify a regular expression so the AWS AppSync can validate against multiple client identifiers at a time.
  final pulumi.Input<String?>? clientId,

  /// Number of milliseconds a token is valid after being issued to a user.
  final pulumi.Input<int?>? iatTtl,

  /// Issuer for the OpenID Connect configuration. The issuer returned by discovery MUST exactly match the value of iss in the ID Token.
  required final pulumi.Input<String> issuer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authTtl': ?authTtl,
      'clientId': ?clientId,
      'iatTtl': ?iatTtl,
      'issuer': issuer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authTtl: pulumi.decodeOptionalInput(map['authTtl'], pulumi.decodeInt),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      iatTtl: pulumi.decodeOptionalInput(map['iatTtl'], pulumi.decodeInt),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
    );
  }
}
