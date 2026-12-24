// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_attributes.dart';
import 'key_release_policy.dart';
import 'rotation_policy.dart';

/// The properties of the key.
class const KeyProperties({
  /// The attributes of the key.
  final pulumi.Input<KeyAttributes?>? attributes,

  /// The elliptic curve name. For valid values, see JsonWebKeyCurveName. Default for EC and EC-HSM keys is P-256
  final pulumi.Input<dynamic>? curveName,
  final pulumi.Input<List<dynamic>?>? keyOps,

  /// The key size in bits. For example: 2048, 3072, or 4096 for RSA. Default for RSA and RSA-HSM keys is 2048. Exception made for bring your own key (BYOK), key exchange keys default to 4096.
  final pulumi.Input<int?>? keySize,

  /// The type of the key. For valid values, see JsonWebKeyType.
  final pulumi.Input<dynamic>? kty,

  /// Key release policy in response. It will be used for both output and input. Omitted if empty
  final pulumi.Input<KeyReleasePolicy?>? releasePolicy,

  /// Key rotation policy in response. It will be used for both output and input. Omitted if empty
  final pulumi.Input<RotationPolicy?>? rotationPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            KeyAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'curveName': ?curveName,
      'keyOps': ?keyOps,
      'keySize': ?keySize,
      'kty': ?kty,
      'releasePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            KeyReleasePolicy,
            Map<String, dynamic>
          >(releasePolicy, (value) => value.toMap()),
      'rotationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RotationPolicy,
            Map<String, dynamic>
          >(rotationPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        KeyAttributes.fromMap,
      ),
      curveName: pulumi.decodeOptionalInput(map['curveName'], (value) => value),
      keyOps: pulumi.decodeOptionalInput(
        map['keyOps'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      keySize: pulumi.decodeOptionalInput(map['keySize'], pulumi.decodeInt),
      kty: pulumi.decodeOptionalInput(map['kty'], (value) => value),
      releasePolicy: pulumi.decodeOptionalObjectInput(
        map['releasePolicy'],
        KeyReleasePolicy.fromMap,
      ),
      rotationPolicy: pulumi.decodeOptionalObjectInput(
        map['rotationPolicy'],
        RotationPolicy.fromMap,
      ),
    );
  }
}
