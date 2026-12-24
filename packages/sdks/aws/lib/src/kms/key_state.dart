// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Key resources.
class const KeyState({
  /// ARN of the key.
  final pulumi.Input<String?>? arn,

  /// Whether to bypass the key policy lockout safety check. Setting this value to true increases the risk that the KMS key becomes unmanageable. Do not set this value to true indiscriminately. For more information, refer to the scenario in the [Default Key Policy](https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html#key-policy-default-allow-root-enable-iam) section in the _AWS KMS Developer Guide_. The default value is `false`.
  final pulumi.Input<bool?>? bypassPolicyLockoutSafetyCheck,

  /// ID of the KMS [Custom Key Store](https://docs.aws.amazon.com/kms/latest/developerguide/create-cmk-keystore.html) where the key will be stored instead of KMS (eg CloudHSM).
  final pulumi.Input<String?>? customKeyStoreId,

  /// Whether the key contains a symmetric key or an asymmetric key pair and the encryption algorithms or signing algorithms that the key supports. Valid values: `SYMMETRIC_DEFAULT`, `RSA_2048`, `RSA_3072`, `RSA_4096`, `HMAC_224`, `HMAC_256`, `HMAC_384`, `HMAC_512`, `ECC_NIST_P256`, `ECC_NIST_P384`, `ECC_NIST_P521`, `ECC_SECG_P256K1`, `ML_DSA_44`, `ML_DSA_65`, `ML_DSA_87`, `SM2` (China Regions only), or `ECC_NIST_EDWARDS25519`. Defaults to `SYMMETRIC_DEFAULT`. For help with choosing a key spec, see the [AWS KMS Developer Guide](https://docs.aws.amazon.com/kms/latest/developerguide/symm-asymm-choose.html).
  final pulumi.Input<String?>? customerMasterKeySpec,

  /// Waiting period, specified in number of days. After the waiting period ends, AWS KMS deletes the KMS key. If you specify a value, it must be between `7` and `30`, inclusive. If you do not specify a value, it defaults to `30`. If the KMS key is a multi-Region primary key with replicas, the waiting period begins when the last of its replica keys is deleted. Otherwise, the waiting period begins immediately.
  final pulumi.Input<int?>? deletionWindowInDays,

  /// Description of the key as viewed in AWS console.
  final pulumi.Input<String?>? description,

  /// Whether [key rotation](http://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html) is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? enableKeyRotation,

  /// Whether the key is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? isEnabled,

  /// Globally unique identifier for the key.
  final pulumi.Input<String?>? keyId,

  /// Intended use of the key. Valid values: `ENCRYPT_DECRYPT`, `SIGN_VERIFY`, `GENERATE_VERIFY_MAC`, or `KEY_AGREEMENT`. Defaults to `ENCRYPT_DECRYPT`.
  final pulumi.Input<String?>? keyUsage,

  /// Whether the KMS key is a multi-Region (`true`) or regional (`false`) key. Defaults to `false`.
  final pulumi.Input<bool?>? multiRegion,

  /// Valid policy JSON document. Although this is a key policy, not an IAM policy, an `aws.iam.getPolicyDocument`, in the form that designates a principal, can be used. For more information about building policy documents with Terraform, see the AWS IAM Policy Document Guide.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Custom period of time between each rotation date. Must be a number between 90 and 2560 (inclusive).
  final pulumi.Input<int?>? rotationPeriodInDays,

  /// Map of tags to assign to the object. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// External key that serves as key material for the KMS key in an external key store.
  ///
  /// &gt; **NOTE:** Note: All KMS keys must have a key policy. If a key policy is not specified, AWS gives the KMS key a [default key policy](https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html#key-policy-default) that gives all principals in the owning account unlimited access to all KMS operations for the key. This default key policy effectively delegates all access control to IAM policies and KMS grants.
  final pulumi.Input<String?>? xksKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bypassPolicyLockoutSafetyCheck': ?bypassPolicyLockoutSafetyCheck,
      'customKeyStoreId': ?customKeyStoreId,
      'customerMasterKeySpec': ?customerMasterKeySpec,
      'deletionWindowInDays': ?deletionWindowInDays,
      'description': ?description,
      'enableKeyRotation': ?enableKeyRotation,
      'isEnabled': ?isEnabled,
      'keyId': ?keyId,
      'keyUsage': ?keyUsage,
      'multiRegion': ?multiRegion,
      'policy': ?policy,
      'region': ?region,
      'rotationPeriodInDays': ?rotationPeriodInDays,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'xksKeyId': ?xksKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bypassPolicyLockoutSafetyCheck: pulumi.decodeOptionalInput(
        map['bypassPolicyLockoutSafetyCheck'],
        pulumi.decodeBool,
      ),
      customKeyStoreId: pulumi.decodeOptionalInput(
        map['customKeyStoreId'],
        pulumi.decodeString,
      ),
      customerMasterKeySpec: pulumi.decodeOptionalInput(
        map['customerMasterKeySpec'],
        pulumi.decodeString,
      ),
      deletionWindowInDays: pulumi.decodeOptionalInput(
        map['deletionWindowInDays'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableKeyRotation: pulumi.decodeOptionalInput(
        map['enableKeyRotation'],
        pulumi.decodeBool,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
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
      rotationPeriodInDays: pulumi.decodeOptionalInput(
        map['rotationPeriodInDays'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      xksKeyId: pulumi.decodeOptionalInput(
        map['xksKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
