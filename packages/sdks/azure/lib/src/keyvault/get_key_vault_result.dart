// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_key_vault_access_policy.dart';
import 'get_key_vault_network_acl.dart';

/// Result data returned by getKeyVault.
class const GetKeyVaultResult({
  /// One or more `accessPolicy` blocks as defined below.
  final List<GetKeyVaultAccessPolicy>? accessPolicies,

  /// Is Role Based Access Control (RBAC) for authorization of data actions enabled on this Key Vault?
  final bool? enableRbacAuthorization,

  /// Can Azure Virtual Machines retrieve certificates stored as secrets from the Key Vault?
  final bool? enabledForDeployment,

  /// Can Azure Disk Encryption retrieve secrets from the Key Vault?
  final bool? enabledForDiskEncryption,

  /// Can Azure Resource Manager retrieve secrets from the Key Vault?
  final bool? enabledForTemplateDeployment,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region in which the Key Vault exists.
  final String? location,
  final String? name,
  final List<GetKeyVaultNetworkAcl>? networkAcls,

  /// Is public network access enabled on this Key Vault?
  final bool? publicNetworkAccessEnabled,

  /// Is purge protection enabled on this Key Vault?
  final bool? purgeProtectionEnabled,
  final bool? rbacAuthorizationEnabled,
  final String? resourceGroupName,

  /// The Name of the SKU used for this Key Vault.
  final String? skuName,

  /// A mapping of tags assigned to the Key Vault.
  final Map<String, String>? tags,

  /// The Azure Active Directory Tenant ID used to authenticate requests for this Key Vault.
  final String? tenantId,

  /// The URI of the vault for performing operations on keys and secrets.
  final String? vaultUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies': ?switch (accessPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKeyVaultAccessPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enableRbacAuthorization': ?enableRbacAuthorization,
      'enabledForDeployment': ?enabledForDeployment,
      'enabledForDiskEncryption': ?enabledForDiskEncryption,
      'enabledForTemplateDeployment': ?enabledForTemplateDeployment,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkAcls': ?switch (networkAcls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetKeyVaultNetworkAcl, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'purgeProtectionEnabled': ?purgeProtectionEnabled,
      'rbacAuthorizationEnabled': ?rbacAuthorizationEnabled,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
      'tenantId': ?tenantId,
      'vaultUri': ?vaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeOptional(
        map['accessPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetKeyVaultAccessPolicy.fromMap),
      ),
      enableRbacAuthorization: pulumi.decodeOptional(
        map['enableRbacAuthorization'],
        pulumi.decodeBool,
      ),
      enabledForDeployment: pulumi.decodeOptional(
        map['enabledForDeployment'],
        pulumi.decodeBool,
      ),
      enabledForDiskEncryption: pulumi.decodeOptional(
        map['enabledForDiskEncryption'],
        pulumi.decodeBool,
      ),
      enabledForTemplateDeployment: pulumi.decodeOptional(
        map['enabledForTemplateDeployment'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAcls: pulumi.decodeOptional(
        map['networkAcls'],
        (value) =>
            pulumi.decodeObjectList(value, GetKeyVaultNetworkAcl.fromMap),
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      purgeProtectionEnabled: pulumi.decodeOptional(
        map['purgeProtectionEnabled'],
        pulumi.decodeBool,
      ),
      rbacAuthorizationEnabled: pulumi.decodeOptional(
        map['rbacAuthorizationEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      vaultUri: pulumi.decodeOptional(map['vaultUri'], pulumi.decodeString),
    );
  }
}
