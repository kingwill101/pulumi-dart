// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_key_multi_region_configuration.dart';
import 'get_key_xks_key_configuration.dart';

/// Result data returned by getKey.
class const GetKeyResult({
  /// Key ARN of a primary or replica key of a multi-Region key.
  final String? arn,

  /// Twelve-digit account ID of the AWS account that owns the key.
  final String? awsAccountId,

  /// Cluster ID of the AWS CloudHSM cluster that contains the key material for the KMS key.
  final String? cloudHsmClusterId,

  /// Date and time when the key was created.
  final String? creationDate,

  /// Unique identifier for the custom key store that contains the KMS key.
  final String? customKeyStoreId,

  /// See `keySpec`.
  final String? customerMasterKeySpec,

  /// Date and time after which AWS KMS deletes the key. This value is present only when `keyState` is `PendingDeletion`, otherwise this value is 0.
  final String? deletionDate,

  /// Description of the key.
  final String? description,

  /// Whether the key is enabled. When `keyState` is `Enabled` this value is true, otherwise it is false.
  final bool? enabled,

  /// Whether the key's key material expires. This value is present only when `origin` is `EXTERNAL`, otherwise this value is empty.
  final String? expirationModel,
  final List<String>? grantTokens,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyId,

  /// Manager of the key.
  final String? keyManager,

  /// Type of key material in the KMS key.
  final String? keySpec,

  /// State of the key.
  final String? keyState,

  /// Intended use of the key.
  final String? keyUsage,

  /// Whether the KMS key is a multi-Region (`true`) or regional (`false`) key.
  final bool? multiRegion,

  /// Primary and replica keys in same multi-Region key. Present only when the value of `multiRegion` is `true`. See `multiRegionConfiguration` Block below.
  final List<GetKeyMultiRegionConfiguration>? multiRegionConfigurations,

  /// Source of the key material. When this value is `AWS_KMS`, AWS KMS created the key material. When this value is `EXTERNAL`, the key material was imported from your existing key management infrastructure or the CMK lacks key material.
  final String? origin,

  /// Waiting period before the primary key in a multi-Region key is deleted.
  final int? pendingDeletionWindowInDays,

  /// AWS Region of a primary or replica key in a multi-Region key.
  final String? region,

  /// Time at which the imported key material expires. This value is present only when `origin` is `EXTERNAL` and whose `expirationModel` is `KEY_MATERIAL_EXPIRES`, otherwise this value is 0.
  final String? validTo,

  /// Information about the external key that is associated with a KMS key in an external key store. See `xksKeyConfiguration` Block below.
  final List<GetKeyXksKeyConfiguration>? xksKeyConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'cloudHsmClusterId': ?cloudHsmClusterId,
      'creationDate': ?creationDate,
      'customKeyStoreId': ?customKeyStoreId,
      'customerMasterKeySpec': ?customerMasterKeySpec,
      'deletionDate': ?deletionDate,
      'description': ?description,
      'enabled': ?enabled,
      'expirationModel': ?expirationModel,
      'grantTokens': ?grantTokens,
      'id': ?id,
      'keyId': ?keyId,
      'keyManager': ?keyManager,
      'keySpec': ?keySpec,
      'keyState': ?keyState,
      'keyUsage': ?keyUsage,
      'multiRegion': ?multiRegion,
      'multiRegionConfigurations': ?switch (multiRegionConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKeyMultiRegionConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'origin': ?origin,
      'pendingDeletionWindowInDays': ?pendingDeletionWindowInDays,
      'region': ?region,
      'validTo': ?validTo,
      'xksKeyConfigurations': ?switch (xksKeyConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKeyXksKeyConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptional(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      cloudHsmClusterId: pulumi.decodeOptional(
        map['cloudHsmClusterId'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      customKeyStoreId: pulumi.decodeOptional(
        map['customKeyStoreId'],
        pulumi.decodeString,
      ),
      customerMasterKeySpec: pulumi.decodeOptional(
        map['customerMasterKeySpec'],
        pulumi.decodeString,
      ),
      deletionDate: pulumi.decodeOptional(
        map['deletionDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      expirationModel: pulumi.decodeOptional(
        map['expirationModel'],
        pulumi.decodeString,
      ),
      grantTokens: pulumi.decodeOptional(
        map['grantTokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyId: pulumi.decodeOptional(map['keyId'], pulumi.decodeString),
      keyManager: pulumi.decodeOptional(map['keyManager'], pulumi.decodeString),
      keySpec: pulumi.decodeOptional(map['keySpec'], pulumi.decodeString),
      keyState: pulumi.decodeOptional(map['keyState'], pulumi.decodeString),
      keyUsage: pulumi.decodeOptional(map['keyUsage'], pulumi.decodeString),
      multiRegion: pulumi.decodeOptional(map['multiRegion'], pulumi.decodeBool),
      multiRegionConfigurations: pulumi.decodeOptional(
        map['multiRegionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKeyMultiRegionConfiguration.fromMap,
        ),
      ),
      origin: pulumi.decodeOptional(map['origin'], pulumi.decodeString),
      pendingDeletionWindowInDays: pulumi.decodeOptional(
        map['pendingDeletionWindowInDays'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      validTo: pulumi.decodeOptional(map['validTo'], pulumi.decodeString),
      xksKeyConfigurations: pulumi.decodeOptional(
        map['xksKeyConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetKeyXksKeyConfiguration.fromMap),
      ),
    );
  }
}
