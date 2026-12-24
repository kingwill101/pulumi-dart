// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JsonWebKey({
  /// The "alg" (algorithm) parameter identifies the algorithm intended for
  /// use with the key.  The values used should either be registered in the
  /// IANA "JSON Web Signature and Encryption Algorithms" registry
  /// established by [JWA] or be a value that contains a Collision-
  /// Resistant Name.
  final pulumi.Input<String?>? alg,

  /// The "crv" (curve) parameter identifies the curve type
  final pulumi.Input<String?>? crv,

  /// RSA private exponent or ECC private key
  final pulumi.Input<String?>? d,

  /// RSA Private Key Parameter
  final pulumi.Input<String?>? dp,

  /// RSA Private Key Parameter
  final pulumi.Input<String?>? dq,

  /// RSA public exponent, in Base64
  final pulumi.Input<String?>? e,

  /// Symmetric key
  final pulumi.Input<String?>? k,

  /// The "kid" (key ID) parameter is used to match a specific key.  This
  /// is used, for instance, to choose among a set of keys within a JWK Set
  /// during key rollover.  The structure of the "kid" value is
  /// unspecified.  When "kid" values are used within a JWK Set, different
  /// keys within the JWK Set SHOULD use distinct "kid" values.  (One
  /// example in which different keys might use the same "kid" value is if
  /// they have different "kty" (key type) values but are considered to be
  /// equivalent alternatives by the application using them.)  The "kid"
  /// value is a case-sensitive string.
  final pulumi.Input<String?>? kid,

  /// The "kty" (key type) parameter identifies the cryptographic algorithm
  /// family used with the key, such as "RSA" or "EC". "kty" values should
  /// either be registered in the IANA "JSON Web Key Types" registry
  /// established by [JWA] or be a value that contains a Collision-
  /// Resistant Name.  The "kty" value is a case-sensitive string.
  required final pulumi.Input<String> kty,

  /// RSA modulus, in Base64
  final pulumi.Input<String?>? n,

  /// RSA secret prime
  final pulumi.Input<String?>? p,

  /// RSA secret prime, with p &lt; q
  final pulumi.Input<String?>? q,

  /// RSA Private Key Parameter
  final pulumi.Input<String?>? qi,

  /// Use ("public key use") identifies the intended use of
  /// the public key. The "use" parameter is employed to indicate whether
  /// a public key is used for encrypting data or verifying the signature
  /// on data. Values are commonly "sig" (signature) or "enc" (encryption).
  final pulumi.Input<String?>? use,

  /// X coordinate for the Elliptic Curve point
  final pulumi.Input<String?>? x,

  /// The "x5c" (X.509 certificate chain) parameter contains a chain of one
  /// or more PKIX certificates [RFC5280].  The certificate chain is
  /// represented as a JSON array of certificate value strings.  Each
  /// string in the array is a base64-encoded (Section 4 of [RFC4648] --
  /// not base64url-encoded) DER [ITU.X690.1994] PKIX certificate value.
  /// The PKIX certificate containing the key value MUST be the first
  /// certificate.
  final pulumi.Input<List<String>?>? x5C,

  /// Y coordinate for the Elliptic Curve point
  final pulumi.Input<String?>? y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alg': ?alg,
      'crv': ?crv,
      'd': ?d,
      'dp': ?dp,
      'dq': ?dq,
      'e': ?e,
      'k': ?k,
      'kid': ?kid,
      'kty': kty,
      'n': ?n,
      'p': ?p,
      'q': ?q,
      'qi': ?qi,
      'use': ?use,
      'x': ?x,
      'x5C': ?x5C,
      'y': ?y,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alg: pulumi.decodeOptionalInput(map['alg'], pulumi.decodeString),
      crv: pulumi.decodeOptionalInput(map['crv'], pulumi.decodeString),
      d: pulumi.decodeOptionalInput(map['d'], pulumi.decodeString),
      dp: pulumi.decodeOptionalInput(map['dp'], pulumi.decodeString),
      dq: pulumi.decodeOptionalInput(map['dq'], pulumi.decodeString),
      e: pulumi.decodeOptionalInput(map['e'], pulumi.decodeString),
      k: pulumi.decodeOptionalInput(map['k'], pulumi.decodeString),
      kid: pulumi.decodeOptionalInput(map['kid'], pulumi.decodeString),
      kty: pulumi.decodeInput(map['kty'], pulumi.decodeString),
      n: pulumi.decodeOptionalInput(map['n'], pulumi.decodeString),
      p: pulumi.decodeOptionalInput(map['p'], pulumi.decodeString),
      q: pulumi.decodeOptionalInput(map['q'], pulumi.decodeString),
      qi: pulumi.decodeOptionalInput(map['qi'], pulumi.decodeString),
      use: pulumi.decodeOptionalInput(map['use'], pulumi.decodeString),
      x: pulumi.decodeOptionalInput(map['x'], pulumi.decodeString),
      x5C: pulumi.decodeOptionalInput(
        map['x5C'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      y: pulumi.decodeOptionalInput(map['y'], pulumi.decodeString),
    );
  }
}
