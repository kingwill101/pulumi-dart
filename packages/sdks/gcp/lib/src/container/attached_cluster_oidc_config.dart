// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AttachedClusterOidcConfig({
  /// A JSON Web Token (JWT) issuer URI. `issuer` must start with `https://`
  required final pulumi.Input<String> issuerUrl,

  /// OIDC verification keys in JWKS format (RFC 7517).
  final pulumi.Input<String?>? jwks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'issuerUrl': issuerUrl, 'jwks': ?jwks};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerUrl: pulumi.decodeInput(map['issuerUrl'], pulumi.decodeString),
      jwks: pulumi.decodeOptionalInput(map['jwks'], pulumi.decodeString),
    );
  }
}
