// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hardware_profile_response.dart';
import 'network_profile_response.dart';
import 'osprofile_response.dart';
import 'storage_profile_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAzureBareMetalInstance.
class const GetAzureBareMetalInstanceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the Azure Bare Metal Instance unique ID.
  final String? azureBareMetalInstanceId,

  /// Specifies the hardware settings for the Azure Bare Metal Instance.
  final HardwareProfileResponse? hardwareProfile,

  /// Hardware revision of an Azure Bare Metal Instance
  final String? hwRevision,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Specifies the network settings for the Azure Bare Metal Instance.
  final NetworkProfileResponse? networkProfile,

  /// Specifies the operating system settings for the Azure Bare Metal Instance.
  final OSProfileResponse? osProfile,

  /// ARM ID of another AzureBareMetalInstance that will share a network with this AzureBareMetalInstance
  final String? partnerNodeId,

  /// Resource power state
  final String? powerState,

  /// State of provisioning of the AzureBareMetalInstance
  final String? provisioningState,

  /// Resource proximity placement group
  final String? proximityPlacementGroup,

  /// Specifies the storage settings for the Azure Bare Metal Instance disks.
  final StorageProfileResponse? storageProfile,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureBareMetalInstanceId': ?azureBareMetalInstanceId,
      'hardwareProfile': ?hardwareProfile?.toMap(),
      'hwRevision': ?hwRevision,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'osProfile': ?osProfile?.toMap(),
      'partnerNodeId': ?partnerNodeId,
      'powerState': ?powerState,
      'provisioningState': ?provisioningState,
      'proximityPlacementGroup': ?proximityPlacementGroup,
      'storageProfile': ?storageProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureBareMetalInstanceId: pulumi.decodeOptional(
        map['azureBareMetalInstanceId'],
        pulumi.decodeString,
      ),
      hardwareProfile: pulumi.decodeNullableObject(
        map['hardwareProfile'],
        HardwareProfileResponse.fromMap,
      ),
      hwRevision: pulumi.decodeOptional(map['hwRevision'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      osProfile: pulumi.decodeNullableObject(
        map['osProfile'],
        OSProfileResponse.fromMap,
      ),
      partnerNodeId: pulumi.decodeOptional(
        map['partnerNodeId'],
        pulumi.decodeString,
      ),
      powerState: pulumi.decodeOptional(map['powerState'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      proximityPlacementGroup: pulumi.decodeOptional(
        map['proximityPlacementGroup'],
        pulumi.decodeString,
      ),
      storageProfile: pulumi.decodeNullableObject(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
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
    );
  }
}
