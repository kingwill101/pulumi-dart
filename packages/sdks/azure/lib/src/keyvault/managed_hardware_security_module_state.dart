// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_hardware_security_module_network_acls.dart';

/// Input properties used for looking up and filtering ManagedHardwareSecurityModule resources.
class const ManagedHardwareSecurityModuleState({
  /// Specifies a list of administrators object IDs for the key vault Managed Hardware Security Module. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? adminObjectIds,

  /// The URI of the Key Vault Managed Hardware Security Module, used for performing operations on keys.
  final pulumi.Input<String?>? hsmUri,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Key Vault Managed Hardware Security Module. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `networkAcls` block as defined below.
  final pulumi.Input<ManagedHardwareSecurityModuleNetworkAcls?>? networkAcls,

  /// Whether traffic from public networks is permitted. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// Is Purge Protection enabled for this Key Vault Managed Hardware Security Module? Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? purgeProtectionEnabled,

  /// The name of the resource group in which to create the Key Vault Managed Hardware Security Module. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// This attribute can be used for disaster recovery or when creating another Managed HSM that shares the same security domain.
  final pulumi.Input<String?>? securityDomainEncryptedData,

  /// A list of KeyVault certificates resource IDs (minimum of three and up to a maximum of 10) to activate this Managed HSM. More information see [activate-your-managed-hsm](https://learn.microsoft.com/azure/key-vault/managed-hsm/quick-create-cli#activate-your-managed-hsm)
  final pulumi.Input<List<String>?>? securityDomainKeyVaultCertificateIds,

  /// Specifies the minimum number of shares required to decrypt the security domain for recovery. This is required when `securityDomainKeyVaultCertificateIds` is specified. Valid values are between 2 and 10.
  final pulumi.Input<int?>? securityDomainQuorum,

  /// The Name of the SKU used for this Key Vault Managed Hardware Security Module. Possible value is `Standard_B1`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? skuName,

  /// The number of days that items should be retained for once soft-deleted. This value can be between `7` and `90` days. Defaults to `90`. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? softDeleteRetentionDays,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Azure Active Directory Tenant ID that should be used for authenticating requests to the key vault Managed Hardware Security Module. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminObjectIds': ?adminObjectIds,
      'hsmUri': ?hsmUri,
      'location': ?location,
      'name': ?name,
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedHardwareSecurityModuleNetworkAcls,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'purgeProtectionEnabled': ?purgeProtectionEnabled,
      'resourceGroupName': ?resourceGroupName,
      'securityDomainEncryptedData': ?securityDomainEncryptedData,
      'securityDomainKeyVaultCertificateIds':
          ?securityDomainKeyVaultCertificateIds,
      'securityDomainQuorum': ?securityDomainQuorum,
      'skuName': ?skuName,
      'softDeleteRetentionDays': ?softDeleteRetentionDays,
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminObjectIds: pulumi.decodeOptionalInput(
        map['adminObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hsmUri: pulumi.decodeOptionalInput(map['hsmUri'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        ManagedHardwareSecurityModuleNetworkAcls.fromMap,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      purgeProtectionEnabled: pulumi.decodeOptionalInput(
        map['purgeProtectionEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityDomainEncryptedData: pulumi.decodeOptionalInput(
        map['securityDomainEncryptedData'],
        pulumi.decodeString,
      ),
      securityDomainKeyVaultCertificateIds: pulumi.decodeOptionalInput(
        map['securityDomainKeyVaultCertificateIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityDomainQuorum: pulumi.decodeOptionalInput(
        map['securityDomainQuorum'],
        pulumi.decodeInt,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      softDeleteRetentionDays: pulumi.decodeOptionalInput(
        map['softDeleteRetentionDays'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
