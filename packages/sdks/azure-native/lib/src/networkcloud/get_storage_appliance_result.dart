// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrative_credentials_response.dart';
import 'extended_location_response.dart';
import 'secret_rotation_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStorageAppliance.
class const GetStorageApplianceResult({
  /// The credentials of the administrative interface on this storage appliance.
  final AdministrativeCredentialsResponse? administratorCredentials,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The total capacity of the storage appliance. Measured in GiB.
  final double? capacity,

  /// The amount of storage consumed.
  final double? capacityUsed,

  /// The resource ID of the cluster this storage appliance is associated with. Measured in GiB.
  final String? clusterId,

  /// The detailed status of the storage appliance.
  final String? detailedStatus,

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage,

  /// Resource ETag.
  final String? etag,

  /// The extended location of the cluster associated with the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The endpoint for the management interface of the storage appliance.
  final String? managementIpv4Address,

  /// The manufacturer of the storage appliance.
  final String? manufacturer,

  /// The model of the storage appliance.
  final String? model,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the storage appliance.
  final String? provisioningState,

  /// The resource ID of the rack where this storage appliance resides.
  final String? rackId,

  /// The slot the storage appliance is in the rack based on the BOM configuration.
  final double? rackSlot,

  /// The indicator of whether the storage appliance supports remote vendor management.
  final String? remoteVendorManagementFeature,

  /// The indicator of whether the remote vendor management feature is enabled or disabled, or unsupported if it is an unsupported feature.
  final String? remoteVendorManagementStatus,

  /// The list of statuses that represent secret rotation activity.
  final List<SecretRotationStatusResponse>? secretRotationStatus,

  /// The serial number for the storage appliance.
  final String? serialNumber,

  /// The SKU for the storage appliance.
  final String? storageApplianceSkuId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The version of the storage appliance.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorCredentials': ?administratorCredentials?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'capacity': ?capacity,
      'capacityUsed': ?capacityUsed,
      'clusterId': ?clusterId,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'managementIpv4Address': ?managementIpv4Address,
      'manufacturer': ?manufacturer,
      'model': ?model,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'rackId': ?rackId,
      'rackSlot': ?rackSlot,
      'remoteVendorManagementFeature': ?remoteVendorManagementFeature,
      'remoteVendorManagementStatus': ?remoteVendorManagementStatus,
      'secretRotationStatus': ?switch (secretRotationStatus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SecretRotationStatusResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serialNumber': ?serialNumber,
      'storageApplianceSkuId': ?storageApplianceSkuId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorCredentials: pulumi.decodeNullableObject(
        map['administratorCredentials'],
        AdministrativeCredentialsResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      capacity: pulumi.decodeOptional(map['capacity'], pulumi.decodeNumber),
      capacityUsed: pulumi.decodeOptional(
        map['capacityUsed'],
        pulumi.decodeNumber,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementIpv4Address: pulumi.decodeOptional(
        map['managementIpv4Address'],
        pulumi.decodeString,
      ),
      manufacturer: pulumi.decodeOptional(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptional(map['model'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rackId: pulumi.decodeOptional(map['rackId'], pulumi.decodeString),
      rackSlot: pulumi.decodeOptional(map['rackSlot'], pulumi.decodeNumber),
      remoteVendorManagementFeature: pulumi.decodeOptional(
        map['remoteVendorManagementFeature'],
        pulumi.decodeString,
      ),
      remoteVendorManagementStatus: pulumi.decodeOptional(
        map['remoteVendorManagementStatus'],
        pulumi.decodeString,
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
      storageApplianceSkuId: pulumi.decodeOptional(
        map['storageApplianceSkuId'],
        pulumi.decodeString,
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
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
