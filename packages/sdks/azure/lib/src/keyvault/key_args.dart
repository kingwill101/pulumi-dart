// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_release_policy.dart';
import 'key_rotation_policy.dart';

/// {@template pulumi_keyvault_key_key_args_doc}
/// The set of arguments for Key.
/// {@endtemplate}
/// {@macro pulumi_keyvault_key_key_args_doc}
class const KeyArgs({
  /// Specifies the curve to use when creating an `EC` key. Possible values are `P-256`, `P-256K`, `P-384`, and `P-521`. This field will be required in a future release if `keyType` is `EC` or `EC-HSM`. The API will default to `P-256` if nothing is specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? curve,

  /// Expiration UTC datetime (Y-m-d'T'H:M:S'Z').
  ///
  /// &gt; **Note:** Removing this field from the config forces a new resource to be created.
  final pulumi.Input<String?>? expirationDate,

  /// A list of JSON web key operations. Possible values include: `decrypt`, `encrypt`, `sign`, `unwrapKey`, `verify` and `wrapKey`. Please note these values are case-sensitive.
  required final pulumi.Input<List<String>> keyOpts,

  /// Specifies the Size of the RSA key to create in bytes. For example, 1024 or 2048. *Note*: This field is required if `keyType` is `RSA` or `RSA-HSM`. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? keySize,

  /// Specifies the Key Type to use for this Key Vault Key. Possible values are `EC` (Elliptic Curve), `EC-HSM`, `RSA` and `RSA-HSM`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyType,

  /// The ID of the Key Vault where the Key should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyVaultId,

  /// Specifies the name of the Key Vault Key. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Key not usable before the provided UTC datetime (Y-m-d'T'H:M:S'Z').
  ///
  /// &gt; **Note:** Once `expirationDate` is set, it's not possible to unset the key even if it is deleted & recreated as underlying Azure API uses the restore of the purged key.
  final pulumi.Input<String?>? notBeforeDate,

  /// A `releasePolicy` block as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When `releasePolicy` is set, the key is automatically set as exportable by the provider as this is an API requirement.
  final pulumi.Input<KeyReleasePolicy?>? releasePolicy,

  /// A `rotationPolicy` block as defined below.
  final pulumi.Input<KeyRotationPolicy?>? rotationPolicy,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curve': ?curve,
      'expirationDate': ?expirationDate,
      'keyOpts': keyOpts,
      'keySize': ?keySize,
      'keyType': keyType,
      'keyVaultId': keyVaultId,
      'name': ?name,
      'notBeforeDate': ?notBeforeDate,
      'releasePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            KeyReleasePolicy,
            Map<String, dynamic>
          >(releasePolicy, (value) => value.toMap()),
      'rotationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            KeyRotationPolicy,
            Map<String, dynamic>
          >(rotationPolicy, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curve: pulumi.decodeOptionalInput(map['curve'], pulumi.decodeString),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      keyOpts: pulumi.decodeInput(
        map['keyOpts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keySize: pulumi.decodeOptionalInput(map['keySize'], pulumi.decodeInt),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notBeforeDate: pulumi.decodeOptionalInput(
        map['notBeforeDate'],
        pulumi.decodeString,
      ),
      releasePolicy: pulumi.decodeOptionalObjectInput(
        map['releasePolicy'],
        KeyReleasePolicy.fromMap,
      ),
      rotationPolicy: pulumi.decodeOptionalObjectInput(
        map['rotationPolicy'],
        KeyRotationPolicy.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
