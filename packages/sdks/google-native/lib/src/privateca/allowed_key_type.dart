// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ec_key_type.dart';
import 'rsa_key_type.dart';

/// Describes a "type" of key that may be used in a Certificate issued from a CaPool. Note that a single AllowedKeyType may refer to either a fully-qualified key algorithm, such as RSA 4096, or a family of key algorithms, such as any RSA key.
class const AllowedKeyType({
  /// Represents an allowed Elliptic Curve key type.
  final pulumi.Input<EcKeyType?>? ellipticCurve,

  /// Represents an allowed RSA key type.
  final pulumi.Input<RsaKeyType?>? rsa,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ellipticCurve':
          ?pulumi.Input.mapOptionalInputValue<EcKeyType, Map<String, dynamic>>(
            ellipticCurve,
            (value) => value.toMap(),
          ),
      'rsa':
          ?pulumi.Input.mapOptionalInputValue<RsaKeyType, Map<String, dynamic>>(
            rsa,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ellipticCurve: pulumi.decodeOptionalObjectInput(
        map['ellipticCurve'],
        EcKeyType.fromMap,
      ),
      rsa: pulumi.decodeOptionalObjectInput(map['rsa'], RsaKeyType.fromMap),
    );
  }
}
