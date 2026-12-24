// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TokenValidationConfigCredentialsKey({
  /// Algorithm
  /// Available values: "RS256", "RS384", "RS512", "PS256", "PS384", "PS512", "ES256", "ES384", "HS256", "HS384", "HS512".
  required final pulumi.Input<String> alg,

  /// For `alg: ES256` or `alg: ES384`: Curve
  /// Available values: "P-256", "P-384".
  final pulumi.Input<String?>? crv,

  /// For `alg: RS256` or `alg: RS384` or `alg: RS512` or `alg: PS256` or `alg: PS384` or `alg: PS512`: RSA exponent
  final pulumi.Input<String?>? e,

  /// For `alg: HS256` or `alg: HS384` or `alg: HS512`: Symmetric key material. Required for create and PUT update requests.
  final pulumi.Input<String?>? k,

  /// Key ID
  required final pulumi.Input<String> kid,

  /// Key Type
  /// Available values: "RSA", "EC", "oct".
  required final pulumi.Input<String> kty,

  /// For `alg: RS256` or `alg: RS384` or `alg: RS512` or `alg: PS256` or `alg: PS384` or `alg: PS512`: RSA modulus
  final pulumi.Input<String?>? n,

  /// For `alg: ES256` or `alg: ES384`: X EC coordinate
  final pulumi.Input<String?>? x,

  /// For `alg: ES256` or `alg: ES384`: Y EC coordinate
  final pulumi.Input<String?>? y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alg': alg,
      'crv': ?crv,
      'e': ?e,
      'k': ?k,
      'kid': kid,
      'kty': kty,
      'n': ?n,
      'x': ?x,
      'y': ?y,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alg: pulumi.decodeInput(map['alg'], pulumi.decodeString),
      crv: pulumi.decodeOptionalInput(map['crv'], pulumi.decodeString),
      e: pulumi.decodeOptionalInput(map['e'], pulumi.decodeString),
      k: pulumi.decodeOptionalInput(map['k'], pulumi.decodeString),
      kid: pulumi.decodeInput(map['kid'], pulumi.decodeString),
      kty: pulumi.decodeInput(map['kty'], pulumi.decodeString),
      n: pulumi.decodeOptionalInput(map['n'], pulumi.decodeString),
      x: pulumi.decodeOptionalInput(map['x'], pulumi.decodeString),
      y: pulumi.decodeOptionalInput(map['y'], pulumi.decodeString),
    );
  }
}
