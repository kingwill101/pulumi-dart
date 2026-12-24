// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedHardwareSecurityModule.
class const GetManagedHardwareSecurityModuleResult({
  /// Specifies a list of administrators object IDs for the key vault Managed Hardware Security Module.
  final List<String>? adminObjectIds,

  /// The URI of the Hardware Security Module for performing operations on keys and secrets.
  final String? hsmUri,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region in which the Key Vault managed Hardware Security Module exists.
  final String? location,
  final String? name,

  /// Is purge protection enabled on this Key Vault Managed Hardware Security Module?
  final bool? purgeProtectionEnabled,
  final String? resourceGroupName,

  /// The Name of the SKU used for this Key Vault Managed Hardware Security Module.
  final String? skuName,

  /// The number of days that items should be retained for soft-deleted.
  final int? softDeleteRetentionDays,

  /// A mapping of tags assigned to the Key Vault Managed Hardware Security Module.
  final Map<String, String>? tags,

  /// The Azure Active Directory Tenant ID used for authenticating requests to the Key Vault Managed Hardware Security Module.
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminObjectIds': ?adminObjectIds,
      'hsmUri': ?hsmUri,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'purgeProtectionEnabled': ?purgeProtectionEnabled,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'softDeleteRetentionDays': ?softDeleteRetentionDays,
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminObjectIds: pulumi.decodeOptional(
        map['adminObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hsmUri: pulumi.decodeOptional(map['hsmUri'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      purgeProtectionEnabled: pulumi.decodeOptional(
        map['purgeProtectionEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      softDeleteRetentionDays: pulumi.decodeOptional(
        map['softDeleteRetentionDays'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
