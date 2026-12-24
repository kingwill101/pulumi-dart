// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_release_policy.dart';
import 'key_rotation_policy.dart';

/// Input properties used for looking up and filtering Key resources.
class const KeyState({
  /// Specifies the curve to use when creating an `EC` key. Possible values are `P-256`, `P-256K`, `P-384`, and `P-521`. This field will be required in a future release if `keyType` is `EC` or `EC-HSM`. The API will default to `P-256` if nothing is specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? curve,

  /// The RSA public exponent of this Key Vault Key.
  final pulumi.Input<String?>? e,

  /// Expiration UTC datetime (Y-m-d'T'H:M:S'Z').
  ///
  /// &gt; **Note:** Removing this field from the config forces a new resource to be created.
  final pulumi.Input<String?>? expirationDate,

  /// A list of JSON web key operations. Possible values include: `decrypt`, `encrypt`, `sign`, `unwrapKey`, `verify` and `wrapKey`. Please note these values are case-sensitive.
  final pulumi.Input<List<String>?>? keyOpts,

  /// Specifies the Size of the RSA key to create in bytes. For example, 1024 or 2048. *Note*: This field is required if `keyType` is `RSA` or `RSA-HSM`. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? keySize,

  /// Specifies the Key Type to use for this Key Vault Key. Possible values are `EC` (Elliptic Curve), `EC-HSM`, `RSA` and `RSA-HSM`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? keyType,

  /// The ID of the Key Vault where the Key should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? keyVaultId,

  /// The RSA modulus of this Key Vault Key.
  final pulumi.Input<String?>? n,

  /// Specifies the name of the Key Vault Key. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Key not usable before the provided UTC datetime (Y-m-d'T'H:M:S'Z').
  ///
  /// &gt; **Note:** Once `expirationDate` is set, it's not possible to unset the key even if it is deleted & recreated as underlying Azure API uses the restore of the purged key.
  final pulumi.Input<String?>? notBeforeDate,

  /// The OpenSSH encoded public key of this Key Vault Key.
  final pulumi.Input<String?>? publicKeyOpenssh,

  /// The PEM encoded public key of this Key Vault Key.
  final pulumi.Input<String?>? publicKeyPem,

  /// A `releasePolicy` block as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When `releasePolicy` is set, the key is automatically set as exportable by the provider as this is an API requirement.
  final pulumi.Input<KeyReleasePolicy?>? releasePolicy,

  /// The (Versioned) ID for this Key Vault Key. This property points to a specific version of a Key Vault Key, as such using this won't auto-rotate values if used in other Azure Services.
  final pulumi.Input<String?>? resourceId,

  /// The Versionless ID of the Key Vault Key. This property allows other Azure Services (that support it) to auto-rotate their value when the Key Vault Key is updated.
  final pulumi.Input<String?>? resourceVersionlessId,

  /// A `rotationPolicy` block as defined below.
  final pulumi.Input<KeyRotationPolicy?>? rotationPolicy,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The current version of the Key Vault Key.
  final pulumi.Input<String?>? version,

  /// The Base ID of the Key Vault Key.
  final pulumi.Input<String?>? versionlessId,

  /// The EC X component of this Key Vault Key.
  final pulumi.Input<String?>? x,

  /// The EC Y component of this Key Vault Key.
  final pulumi.Input<String?>? y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curve': ?curve,
      'e': ?e,
      'expirationDate': ?expirationDate,
      'keyOpts': ?keyOpts,
      'keySize': ?keySize,
      'keyType': ?keyType,
      'keyVaultId': ?keyVaultId,
      'n': ?n,
      'name': ?name,
      'notBeforeDate': ?notBeforeDate,
      'publicKeyOpenssh': ?publicKeyOpenssh,
      'publicKeyPem': ?publicKeyPem,
      'releasePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            KeyReleasePolicy,
            Map<String, dynamic>
          >(releasePolicy, (value) => value.toMap()),
      'resourceId': ?resourceId,
      'resourceVersionlessId': ?resourceVersionlessId,
      'rotationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            KeyRotationPolicy,
            Map<String, dynamic>
          >(rotationPolicy, (value) => value.toMap()),
      'tags': ?tags,
      'version': ?version,
      'versionlessId': ?versionlessId,
      'x': ?x,
      'y': ?y,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curve: pulumi.decodeOptionalInput(map['curve'], pulumi.decodeString),
      e: pulumi.decodeOptionalInput(map['e'], pulumi.decodeString),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      keyOpts: pulumi.decodeOptionalInput(
        map['keyOpts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keySize: pulumi.decodeOptionalInput(map['keySize'], pulumi.decodeInt),
      keyType: pulumi.decodeOptionalInput(map['keyType'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      n: pulumi.decodeOptionalInput(map['n'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notBeforeDate: pulumi.decodeOptionalInput(
        map['notBeforeDate'],
        pulumi.decodeString,
      ),
      publicKeyOpenssh: pulumi.decodeOptionalInput(
        map['publicKeyOpenssh'],
        pulumi.decodeString,
      ),
      publicKeyPem: pulumi.decodeOptionalInput(
        map['publicKeyPem'],
        pulumi.decodeString,
      ),
      releasePolicy: pulumi.decodeOptionalObjectInput(
        map['releasePolicy'],
        KeyReleasePolicy.fromMap,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceVersionlessId: pulumi.decodeOptionalInput(
        map['resourceVersionlessId'],
        pulumi.decodeString,
      ),
      rotationPolicy: pulumi.decodeOptionalObjectInput(
        map['rotationPolicy'],
        KeyRotationPolicy.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      versionlessId: pulumi.decodeOptionalInput(
        map['versionlessId'],
        pulumi.decodeString,
      ),
      x: pulumi.decodeOptionalInput(map['x'], pulumi.decodeString),
      y: pulumi.decodeOptionalInput(map['y'], pulumi.decodeString),
    );
  }
}
