// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ManagedHardwareSecurityModuleKey resources.
class const ManagedHardwareSecurityModuleKeyState({
  /// Specifies the curve to use when creating an `EC-HSM` key. Possible values are `P-256`, `P-256K`, `P-384`, and `P-521`. This field is required if `keyType` is `EC-HSM`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? curve,

  /// Expiration UTC datetime (Y-m-d'T'H:M:S'Z'). When this parameter gets changed on reruns, if newer date is ahead of current date, an update is performed. If the newer date is before the current date, resource will be force created.
  final pulumi.Input<String?>? expirationDate,

  /// A list of JSON web key operations. Possible values include: `decrypt`, `encrypt`, `sign`, `unwrapKey`, `verify`, `wrapKey` and `import`. Please note these values are case-sensitive.
  final pulumi.Input<List<String>?>? keyOpts,

  /// Specifies the Size of the RSA key to create in bytes. For example, 1024 or 2048. *Note*: This field is required if `keyType` is `RSA-HSM` or `oct-HSM`. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? keySize,

  /// Specifies the Key Type to use for this Key Vault Managed Hardware Security Module Key. Possible values are `EC-HSM`, `oct-HSM` and `RSA-HSM`. More details see [HSM-protected keys](https://learn.microsoft.com/en-us/azure/key-vault/keys/about-keys#hsm-protected-keys). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? keyType,

  /// Specifies the ID of the Key Vault Managed Hardware Security Module that they key will be owned by. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedHsmId,

  /// Specifies the name of the Key Vault Managed Hardware Security Module Key. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Key not usable before the provided UTC datetime (Y-m-d'T'H:M:S'Z').
  ///
  /// &gt; **Note:** Once `expirationDate` is set, it's not possible to unset the key even if it is deleted & recreated as underlying Azure API uses the restore of the purged key.
  final pulumi.Input<String?>? notBeforeDate,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The versioned Key Vault Secret Managed Hardware Security Module Key ID.
  final pulumi.Input<String?>? versionedId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curve': ?curve,
      'expirationDate': ?expirationDate,
      'keyOpts': ?keyOpts,
      'keySize': ?keySize,
      'keyType': ?keyType,
      'managedHsmId': ?managedHsmId,
      'name': ?name,
      'notBeforeDate': ?notBeforeDate,
      'tags': ?tags,
      'versionedId': ?versionedId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curve: pulumi.decodeOptionalInput(map['curve'], pulumi.decodeString),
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
      managedHsmId: pulumi.decodeOptionalInput(
        map['managedHsmId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notBeforeDate: pulumi.decodeOptionalInput(
        map['notBeforeDate'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionedId: pulumi.decodeOptionalInput(
        map['versionedId'],
        pulumi.decodeString,
      ),
    );
  }
}
