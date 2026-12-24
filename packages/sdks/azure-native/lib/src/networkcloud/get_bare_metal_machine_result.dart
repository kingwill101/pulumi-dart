// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrative_credentials_response.dart';
import 'extended_location_response.dart';
import 'hardware_inventory_response.dart';
import 'hardware_validation_status_response.dart';
import 'runtime_protection_status_response.dart';
import 'secret_rotation_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getBareMetalMachine.
class const GetBareMetalMachineResult({
  /// The list of resource IDs for the other Microsoft.NetworkCloud resources that have attached this network.
  final List<String>? associatedResourceIds,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The connection string for the baseboard management controller including IP address and protocol.
  final String? bmcConnectionString,

  /// The credentials of the baseboard management controller on this bare metal machine.
  final AdministrativeCredentialsResponse? bmcCredentials,

  /// The MAC address of the BMC device.
  final String? bmcMacAddress,

  /// The MAC address of a NIC connected to the PXE network.
  final String? bootMacAddress,

  /// The resource ID of the cluster this bare metal machine is associated with.
  final String? clusterId,

  /// The cordon status of the bare metal machine.
  final String? cordonStatus,

  /// The more detailed status of the bare metal machine.
  final String? detailedStatus,

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage,

  /// Resource ETag.
  final String? etag,

  /// The extended location of the cluster associated with the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// The hardware inventory, including information acquired from the model/sku information and from the ironic inspector.
  final HardwareInventoryResponse? hardwareInventory,

  /// The details of the latest hardware validation performed for this bare metal machine.
  final HardwareValidationStatusResponse? hardwareValidationStatus,

  /// Field Deprecated. These fields will be empty/omitted. The list of the resource IDs for the HybridAksClusters that have nodes hosted on this bare metal machine.
  final List<String>? hybridAksClustersAssociatedIds,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of this machine represented by the host object in the Cluster's Kubernetes control plane.
  final String? kubernetesNodeName,

  /// The version of Kubernetes running on this machine.
  final String? kubernetesVersion,

  /// The geo-location where the resource lives
  final String? location,

  /// The cluster version that has been applied to this machine during deployment or a version update.
  final String? machineClusterVersion,

  /// The custom details provided by the customer.
  final String? machineDetails,

  /// The OS-level hostname assigned to this machine.
  final String? machineName,

  /// The list of roles that are assigned to the cluster node running on this machine.
  final List<String>? machineRoles,

  /// The unique internal identifier of the bare metal machine SKU.
  final String? machineSkuId,

  /// The name of the resource
  final String? name,

  /// The IPv4 address that is assigned to the bare metal machine during the cluster deployment.
  final String? oamIpv4Address,

  /// The IPv6 address that is assigned to the bare metal machine during the cluster deployment.
  final String? oamIpv6Address,

  /// The image that is currently provisioned to the OS disk.
  final String? osImage,

  /// The power state derived from the baseboard management controller.
  final String? powerState,

  /// The provisioning state of the bare metal machine.
  final String? provisioningState,

  /// The resource ID of the rack where this bare metal machine resides.
  final String? rackId,

  /// The rack slot in which this bare metal machine is located, ordered from the bottom up i.e. the lowest slot is 1.
  final double? rackSlot,

  /// The indicator of whether the bare metal machine is ready to receive workloads.
  final String? readyState,

  /// The runtime protection status of the bare metal machine.
  final RuntimeProtectionStatusResponse? runtimeProtectionStatus,

  /// The list of statuses that represent secret rotation activity.
  final List<SecretRotationStatusResponse>? secretRotationStatus,

  /// The serial number of the bare metal machine.
  final String? serialNumber,

  /// The discovered value of the machine's service tag.
  final String? serviceTag,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Field Deprecated. These fields will be empty/omitted. The list of the resource IDs for the VirtualMachines that are hosted on this bare metal machine.
  final List<String>? virtualMachinesAssociatedIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedResourceIds': ?associatedResourceIds,
      'azureApiVersion': ?azureApiVersion,
      'bmcConnectionString': ?bmcConnectionString,
      'bmcCredentials': ?bmcCredentials?.toMap(),
      'bmcMacAddress': ?bmcMacAddress,
      'bootMacAddress': ?bootMacAddress,
      'clusterId': ?clusterId,
      'cordonStatus': ?cordonStatus,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'hardwareInventory': ?hardwareInventory?.toMap(),
      'hardwareValidationStatus': ?hardwareValidationStatus?.toMap(),
      'hybridAksClustersAssociatedIds': ?hybridAksClustersAssociatedIds,
      'id': ?id,
      'kubernetesNodeName': ?kubernetesNodeName,
      'kubernetesVersion': ?kubernetesVersion,
      'location': ?location,
      'machineClusterVersion': ?machineClusterVersion,
      'machineDetails': ?machineDetails,
      'machineName': ?machineName,
      'machineRoles': ?machineRoles,
      'machineSkuId': ?machineSkuId,
      'name': ?name,
      'oamIpv4Address': ?oamIpv4Address,
      'oamIpv6Address': ?oamIpv6Address,
      'osImage': ?osImage,
      'powerState': ?powerState,
      'provisioningState': ?provisioningState,
      'rackId': ?rackId,
      'rackSlot': ?rackSlot,
      'readyState': ?readyState,
      'runtimeProtectionStatus': ?runtimeProtectionStatus?.toMap(),
      'secretRotationStatus': ?switch (secretRotationStatus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SecretRotationStatusResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serialNumber': ?serialNumber,
      'serviceTag': ?serviceTag,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualMachinesAssociatedIds': ?virtualMachinesAssociatedIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedResourceIds: pulumi.decodeOptional(
        map['associatedResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bmcConnectionString: pulumi.decodeOptional(
        map['bmcConnectionString'],
        pulumi.decodeString,
      ),
      bmcCredentials: pulumi.decodeNullableObject(
        map['bmcCredentials'],
        AdministrativeCredentialsResponse.fromMap,
      ),
      bmcMacAddress: pulumi.decodeOptional(
        map['bmcMacAddress'],
        pulumi.decodeString,
      ),
      bootMacAddress: pulumi.decodeOptional(
        map['bootMacAddress'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      cordonStatus: pulumi.decodeOptional(
        map['cordonStatus'],
        pulumi.decodeString,
      ),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hardwareInventory: pulumi.decodeNullableObject(
        map['hardwareInventory'],
        HardwareInventoryResponse.fromMap,
      ),
      hardwareValidationStatus: pulumi.decodeNullableObject(
        map['hardwareValidationStatus'],
        HardwareValidationStatusResponse.fromMap,
      ),
      hybridAksClustersAssociatedIds: pulumi.decodeOptional(
        map['hybridAksClustersAssociatedIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kubernetesNodeName: pulumi.decodeOptional(
        map['kubernetesNodeName'],
        pulumi.decodeString,
      ),
      kubernetesVersion: pulumi.decodeOptional(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      machineClusterVersion: pulumi.decodeOptional(
        map['machineClusterVersion'],
        pulumi.decodeString,
      ),
      machineDetails: pulumi.decodeOptional(
        map['machineDetails'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeOptional(
        map['machineName'],
        pulumi.decodeString,
      ),
      machineRoles: pulumi.decodeOptional(
        map['machineRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      machineSkuId: pulumi.decodeOptional(
        map['machineSkuId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oamIpv4Address: pulumi.decodeOptional(
        map['oamIpv4Address'],
        pulumi.decodeString,
      ),
      oamIpv6Address: pulumi.decodeOptional(
        map['oamIpv6Address'],
        pulumi.decodeString,
      ),
      osImage: pulumi.decodeOptional(map['osImage'], pulumi.decodeString),
      powerState: pulumi.decodeOptional(map['powerState'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rackId: pulumi.decodeOptional(map['rackId'], pulumi.decodeString),
      rackSlot: pulumi.decodeOptional(map['rackSlot'], pulumi.decodeNumber),
      readyState: pulumi.decodeOptional(map['readyState'], pulumi.decodeString),
      runtimeProtectionStatus: pulumi.decodeNullableObject(
        map['runtimeProtectionStatus'],
        RuntimeProtectionStatusResponse.fromMap,
      ),
      secretRotationStatus: pulumi.decodeOptional(
        map['secretRotationStatus'],
        (value) => pulumi.decodeObjectList(
          value,
          SecretRotationStatusResponse.fromMap,
        ),
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      serviceTag: pulumi.decodeOptional(map['serviceTag'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualMachinesAssociatedIds: pulumi.decodeOptional(
        map['virtualMachinesAssociatedIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
