// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkloadIdentityPoolJwksKey({
  /// The algorithm intended for use with the key (e.g. `RS256`).
  required final pulumi.Input<String> alg,

  /// The exponent for the RSA public key.
  required final pulumi.Input<String> e,

  /// The unique identifier for the key.
  required final pulumi.Input<String> kid,

  /// The key type (e.g. `RSA`).
  required final pulumi.Input<String> kty,

  /// The modulus for the RSA public key.
  required final pulumi.Input<String> n,

  /// The intended use of the public key (e.g. `sig`).
  required final pulumi.Input<String> use,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alg': alg,
      'e': e,
      'kid': kid,
      'kty': kty,
      'n': n,
      'use': use,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alg: pulumi.decodeInput(map['alg'], pulumi.decodeString),
      e: pulumi.decodeInput(map['e'], pulumi.decodeString),
      kid: pulumi.decodeInput(map['kid'], pulumi.decodeString),
      kty: pulumi.decodeInput(map['kty'], pulumi.decodeString),
      n: pulumi.decodeInput(map['n'], pulumi.decodeString),
      use: pulumi.decodeInput(map['use'], pulumi.decodeString),
    );
  }
}
