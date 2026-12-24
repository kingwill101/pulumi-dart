// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ExternalKey resources.
class const ExternalKeyState({
  /// ARN of the key.
  final pulumi.Input<String?>? arn,

  /// Whether to disable the policy lockout check performed when creating or updating the key's policy. Setting this value to `true` increases the risk that the key becomes unmanageable. For more information, refer to the scenario in the [Default Key Policy](https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html#key-policy-default-allow-root-enable-iam) section in the KMS Developer Guide. Defaults to `false`.
  final pulumi.Input<bool?>? bypassPolicyLockoutSafetyCheck,

  /// Duration in days after which the key is deleted after destruction of the resource. Must be between `7` and `30` days. Defaults to `30`.
  final pulumi.Input<int?>? deletionWindowInDays,

  /// Description of the key.
  final pulumi.Input<String?>? description,

  /// Whether the key is enabled. Keys pending import can only be `false`. Imported keys default to `true` unless expired.
  final pulumi.Input<bool?>? enabled,

  /// Whether the key material expires. Empty when pending key material import, otherwise `KEY_MATERIAL_EXPIRES` or `KEY_MATERIAL_DOES_NOT_EXPIRE`.
  final pulumi.Input<String?>? expirationModel,

  /// Base64 encoded 256-bit symmetric encryption key material to import. The CMK is permanently associated with this key material. The same key material can be reimported, but you cannot import different key material.
  final pulumi.Input<String?>? keyMaterialBase64,

  /// Whether the key contains a symmetric key or an asymmetric key pair and the encryption algorithms or signing algorithms that the key supports. Valid values: `SYMMETRIC_DEFAULT`, `RSA_2048`, `RSA_3072`, `RSA_4096`, `HMAC_224`, `HMAC_256`, `HMAC_384`, `HMAC_512`, `ECC_NIST_P256`, `ECC_NIST_P384`, `ECC_NIST_P521`, `ECC_SECG_P256K1`, `ML_DSA_44`, `ML_DSA_65`, `ML_DSA_87`, or `SM2` (China Regions only). Defaults to `SYMMETRIC_DEFAULT`. For help with choosing a key spec, see the [AWS KMS Developer Guide](https://docs.aws.amazon.com/kms/latest/developerguide/symm-asymm-choose.html).
  final pulumi.Input<String?>? keySpec,

  /// State of the CMK.
  final pulumi.Input<String?>? keyState,

  /// Intended use of the key. Valid values: `ENCRYPT_DECRYPT`, `SIGN_VERIFY`, or `GENERATE_VERIFY_MAC`. Defaults to `ENCRYPT_DECRYPT`.
  final pulumi.Input<String?>? keyUsage,

  /// Whether the KMS key is a multi-Region (`true`) or regional (`false`) key. Defaults to `false`.
  final pulumi.Input<bool?>? multiRegion,

  /// Key policy JSON document. If you do not provide a key policy, AWS KMS attaches a default key policy to the CMK.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of tags to assign to the key. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Time at which the imported key material expires. When the key material expires, AWS KMS deletes the key material and the CMK becomes unusable. If not specified, key material does not expire. Valid values: [RFC3339 time string](https://tools.ietf.org/html/rfc3339#section-5.8) (`YYYY-MM-DDTHH:MM:SSZ`)
  final pulumi.Input<String?>? validTo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bypassPolicyLockoutSafetyCheck': ?bypassPolicyLockoutSafetyCheck,
      'deletionWindowInDays': ?deletionWindowInDays,
      'description': ?description,
      'enabled': ?enabled,
      'expirationModel': ?expirationModel,
      'keyMaterialBase64': ?keyMaterialBase64,
      'keySpec': ?keySpec,
      'keyState': ?keyState,
      'keyUsage': ?keyUsage,
      'multiRegion': ?multiRegion,
      'policy': ?policy,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'validTo': ?validTo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bypassPolicyLockoutSafetyCheck: pulumi.decodeOptionalInput(
        map['bypassPolicyLockoutSafetyCheck'],
        pulumi.decodeBool,
      ),
      deletionWindowInDays: pulumi.decodeOptionalInput(
        map['deletionWindowInDays'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expirationModel: pulumi.decodeOptionalInput(
        map['expirationModel'],
        pulumi.decodeString,
      ),
      keyMaterialBase64: pulumi.decodeOptionalInput(
        map['keyMaterialBase64'],
        pulumi.decodeString,
      ),
      keySpec: pulumi.decodeOptionalInput(map['keySpec'], pulumi.decodeString),
      keyState: pulumi.decodeOptionalInput(
        map['keyState'],
        pulumi.decodeString,
      ),
      keyUsage: pulumi.decodeOptionalInput(
        map['keyUsage'],
        pulumi.decodeString,
      ),
      multiRegion: pulumi.decodeOptionalInput(
        map['multiRegion'],
        pulumi.decodeBool,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validTo: pulumi.decodeOptionalInput(map['validTo'], pulumi.decodeString),
    );
  }
}
