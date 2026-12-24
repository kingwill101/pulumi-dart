// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_capacity_response.dart';
import 'extended_location_response.dart';
import 'storage_qo_spolicy_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCloud.
class const GetCloudResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Capacity of the cloud.
  final CloudCapacityResponse? cloudCapacity,

  /// Name of the cloud in VMMServer.
  final String? cloudName,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Resource Id
  final String? id,

  /// Gets or sets the inventory Item ID for the resource.
  final String? inventoryItemId,

  /// Gets or sets the location.
  final String? location,

  /// Resource Name
  final String? name,

  /// Gets or sets the provisioning state.
  final String? provisioningState,

  /// List of QoS policies available for the cloud.
  final List<StorageQoSPolicyResponse>? storageQoSPolicies,

  /// The system data.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource Type
  final String? type,

  /// Unique ID of the cloud.
  final String? uuid,

  /// ARM Id of the vmmServer resource in which this resource resides.
  final String? vmmServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cloudCapacity': ?cloudCapacity?.toMap(),
      'cloudName': ?cloudName,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'inventoryItemId': ?inventoryItemId,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'storageQoSPolicies': ?switch (storageQoSPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StorageQoSPolicyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uuid': ?uuid,
      'vmmServerId': ?vmmServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cloudCapacity: pulumi.decodeNullableObject(
        map['cloudCapacity'],
        CloudCapacityResponse.fromMap,
      ),
      cloudName: pulumi.decodeOptional(map['cloudName'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inventoryItemId: pulumi.decodeOptional(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageQoSPolicies: pulumi.decodeOptional(
        map['storageQoSPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, StorageQoSPolicyResponse.fromMap),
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
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      vmmServerId: pulumi.decodeOptional(
        map['vmmServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
