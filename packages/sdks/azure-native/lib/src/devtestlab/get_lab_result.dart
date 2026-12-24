// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lab_announcement_properties_response.dart';
import 'lab_support_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getLab.
class GetLabResult {
  /// The properties of any lab announcement associated with this lab
  final LabAnnouncementPropertiesResponse? announcement;

  /// The lab's artifact storage account.
  final String? artifactsStorageAccount;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The creation date of the lab.
  final String? createdDate;

  /// The lab's default premium storage account.
  final String? defaultPremiumStorageAccount;

  /// The lab's default storage account.
  final String? defaultStorageAccount;

  /// The access rights to be granted to the user when provisioning an environment
  final String? environmentPermission;

  /// Extended properties of the lab used for experimental features
  final Map<String, String>? extendedProperties;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Type of storage used by the lab. It can be either Premium or Standard. Default is Premium.
  final String? labStorageType;

  /// The load balancer used to for lab VMs that use shared IP address.
  final String? loadBalancerId;

  /// The geo-location where the resource lives
  final String? location;

  /// The ordered list of artifact resource IDs that should be applied on all Linux VM creations by default, prior to the artifacts specified by the user.
  final List<String>? mandatoryArtifactsResourceIdsLinux;

  /// The ordered list of artifact resource IDs that should be applied on all Windows VM creations by default, prior to the artifacts specified by the user.
  final List<String>? mandatoryArtifactsResourceIdsWindows;

  /// The name of the resource
  final String? name;

  /// The Network Security Group attached to the lab VMs Network interfaces to restrict open ports.
  final String? networkSecurityGroupId;

  /// The lab's premium data disk storage account.
  final String? premiumDataDiskStorageAccount;

  /// The setting to enable usage of premium data disks.
  /// When its value is 'Enabled', creation of standard or premium data disks is allowed.
  /// When its value is 'Disabled', only creation of standard data disks is allowed.
  final String? premiumDataDisks;

  /// The provisioning status of the resource.
  final String? provisioningState;

  /// The public IP address for the lab's load balancer.
  final String? publicIpId;

  /// The properties of any lab support message associated with this lab
  final LabSupportPropertiesResponse? support;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The unique immutable identifier of a resource (Guid).
  final String? uniqueIdentifier;

  /// The lab's Key vault.
  final String? vaultName;

  /// The resource group in which all new lab virtual machines will be created. To let DevTest Labs manage resource group creation, set this value to null.
  final String? vmCreationResourceGroup;

  /// Creates a new [GetLabResult].
  /// [announcement] The properties of any lab announcement associated with this lab
  /// [artifactsStorageAccount] The lab's artifact storage account.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [createdDate] The creation date of the lab.
  /// [defaultPremiumStorageAccount] The lab's default premium storage account.
  /// [defaultStorageAccount] The lab's default storage account.
  /// [environmentPermission] The access rights to be granted to the user when provisioning an environment
  /// [extendedProperties] Extended properties of the lab used for experimental features
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [labStorageType] Type of storage used by the lab. It can be either Premium or Standard. Default is Premium.
  /// [loadBalancerId] The load balancer used to for lab VMs that use shared IP address.
  /// [location] The geo-location where the resource lives
  /// [mandatoryArtifactsResourceIdsLinux] The ordered list of artifact resource IDs that should be applied on all Linux VM creations by default, prior to the artifacts specified by the user.
  /// [mandatoryArtifactsResourceIdsWindows] The ordered list of artifact resource IDs that should be applied on all Windows VM creations by default, prior to the artifacts specified by the user.
  /// [name] The name of the resource
  /// [networkSecurityGroupId] The Network Security Group attached to the lab VMs Network interfaces to restrict open ports.
  /// [premiumDataDiskStorageAccount] The lab's premium data disk storage account.
  /// [premiumDataDisks] The setting to enable usage of premium data disks.
  /// [provisioningState] The provisioning status of the resource.
  /// [publicIpId] The public IP address for the lab's load balancer.
  /// [support] The properties of any lab support message associated with this lab
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [uniqueIdentifier] The unique immutable identifier of a resource (Guid).
  /// [vaultName] The lab's Key vault.
  /// [vmCreationResourceGroup] The resource group in which all new lab virtual machines will be created. To let DevTest Labs manage resource group creation, set this value to null.
  new({
    this.announcement,
    this.artifactsStorageAccount,
    this.azureApiVersion,
    this.createdDate,
    this.defaultPremiumStorageAccount,
    this.defaultStorageAccount,
    this.environmentPermission,
    this.extendedProperties,
    this.id,
    String? labStorageType,
    this.loadBalancerId,
    this.location,
    this.mandatoryArtifactsResourceIdsLinux,
    this.mandatoryArtifactsResourceIdsWindows,
    this.name,
    this.networkSecurityGroupId,
    this.premiumDataDiskStorageAccount,
    this.premiumDataDisks,
    this.provisioningState,
    this.publicIpId,
    this.support,
    this.systemData,
    this.tags,
    this.type,
    this.uniqueIdentifier,
    this.vaultName,
    this.vmCreationResourceGroup,
  }) : labStorageType = labStorageType ?? 'Premium';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'announcement': ?announcement?.toMap(),
      'artifactsStorageAccount': ?artifactsStorageAccount,
      'azureApiVersion': ?azureApiVersion,
      'createdDate': ?createdDate,
      'defaultPremiumStorageAccount': ?defaultPremiumStorageAccount,
      'defaultStorageAccount': ?defaultStorageAccount,
      'environmentPermission': ?environmentPermission,
      'extendedProperties': ?extendedProperties,
      'id': ?id,
      'labStorageType': ?labStorageType,
      'loadBalancerId': ?loadBalancerId,
      'location': ?location,
      'mandatoryArtifactsResourceIdsLinux': ?mandatoryArtifactsResourceIdsLinux,
      'mandatoryArtifactsResourceIdsWindows':
          ?mandatoryArtifactsResourceIdsWindows,
      'name': ?name,
      'networkSecurityGroupId': ?networkSecurityGroupId,
      'premiumDataDiskStorageAccount': ?premiumDataDiskStorageAccount,
      'premiumDataDisks': ?premiumDataDisks,
      'provisioningState': ?provisioningState,
      'publicIpId': ?publicIpId,
      'support': ?support?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uniqueIdentifier': ?uniqueIdentifier,
      'vaultName': ?vaultName,
      'vmCreationResourceGroup': ?vmCreationResourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      announcement: pulumi.decodeNullableObject(
        map['announcement'],
        LabAnnouncementPropertiesResponse.fromMap,
      ),
      artifactsStorageAccount: pulumi.decodeOptional(
        map['artifactsStorageAccount'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      defaultPremiumStorageAccount: pulumi.decodeOptional(
        map['defaultPremiumStorageAccount'],
        pulumi.decodeString,
      ),
      defaultStorageAccount: pulumi.decodeOptional(
        map['defaultStorageAccount'],
        pulumi.decodeString,
      ),
      environmentPermission: pulumi.decodeOptional(
        map['environmentPermission'],
        pulumi.decodeString,
      ),
      extendedProperties: pulumi.decodeOptional(
        map['extendedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labStorageType: pulumi.decodeOptional(
        map['labStorageType'],
        pulumi.decodeString,
      ),
      loadBalancerId: pulumi.decodeOptional(
        map['loadBalancerId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mandatoryArtifactsResourceIdsLinux: pulumi.decodeOptional(
        map['mandatoryArtifactsResourceIdsLinux'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mandatoryArtifactsResourceIdsWindows: pulumi.decodeOptional(
        map['mandatoryArtifactsResourceIdsWindows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSecurityGroupId: pulumi.decodeOptional(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      premiumDataDiskStorageAccount: pulumi.decodeOptional(
        map['premiumDataDiskStorageAccount'],
        pulumi.decodeString,
      ),
      premiumDataDisks: pulumi.decodeOptional(
        map['premiumDataDisks'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIpId: pulumi.decodeOptional(map['publicIpId'], pulumi.decodeString),
      support: pulumi.decodeNullableObject(
        map['support'],
        LabSupportPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueIdentifier: pulumi.decodeOptional(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeOptional(map['vaultName'], pulumi.decodeString),
      vmCreationResourceGroup: pulumi.decodeOptional(
        map['vmCreationResourceGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
