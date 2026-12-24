// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_residency_response.dart';
import 'edge_profile_response.dart';
import 'resource_identity_response.dart';
import 'resource_move_details_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDevice.
class const GetDeviceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Type of compute roles configured.
  final List<String>? configuredRoleTypes,

  /// The Data Box Edge/Gateway device culture.
  final String? culture,

  /// The status of the Data Box Edge/Gateway device.
  final String? dataBoxEdgeDeviceStatus,

  /// The details of data-residency related properties for this resource
  final DataResidencyResponse? dataResidency,

  /// The Description of the Data Box Edge/Gateway device.
  final String? description,

  /// The device software version number of the device (eg: 1.2.18105.6).
  final String? deviceHcsVersion,

  /// The Data Box Edge/Gateway device local capacity in MB.
  final double? deviceLocalCapacity,

  /// The Data Box Edge/Gateway device model.
  final String? deviceModel,

  /// The Data Box Edge/Gateway device software version.
  final String? deviceSoftwareVersion,

  /// The type of the Data Box Edge/Gateway device.
  final String? deviceType,

  /// The details of Edge Profile for this resource
  final EdgeProfileResponse? edgeProfile,

  /// The etag for the devices.
  final String? etag,

  /// The Data Box Edge/Gateway device name.
  final String? friendlyName,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// Msi identity of the resource
  final ResourceIdentityResponse? identity,

  /// The kind of the device.
  final String? kind,

  /// Kubernetes Workload Profile
  final String? kubernetesWorkloadProfile,

  /// The location of the device. This is a supported and registered Azure geographical region (for example, West US, East US, or Southeast Asia). The geographical region of a device cannot be changed once it is created, but if an identical geographical region is specified on update, the request will succeed.
  final String? location,

  /// The description of the Data Box Edge/Gateway device model.
  final String? modelDescription,

  /// The object name.
  final String? name,

  /// The number of nodes in the cluster.
  final int? nodeCount,

  /// The details of the move operation on this resource.
  final ResourceMoveDetailsResponse? resourceMoveDetails,

  /// The Serial Number of Data Box Edge/Gateway device.
  final String? serialNumber,

  /// The SKU type.
  final SkuResponse? sku,

  /// DataBoxEdge Resource
  final SystemDataResponse? systemData,

  /// The list of tags that describe the device. These tags can be used to view and group this device (across resource groups).
  final Map<String, String>? tags,

  /// The Data Box Edge/Gateway device timezone.
  final String? timeZone,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configuredRoleTypes': ?configuredRoleTypes,
      'culture': ?culture,
      'dataBoxEdgeDeviceStatus': ?dataBoxEdgeDeviceStatus,
      'dataResidency': ?dataResidency?.toMap(),
      'description': ?description,
      'deviceHcsVersion': ?deviceHcsVersion,
      'deviceLocalCapacity': ?deviceLocalCapacity,
      'deviceModel': ?deviceModel,
      'deviceSoftwareVersion': ?deviceSoftwareVersion,
      'deviceType': ?deviceType,
      'edgeProfile': ?edgeProfile?.toMap(),
      'etag': ?etag,
      'friendlyName': ?friendlyName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'kubernetesWorkloadProfile': ?kubernetesWorkloadProfile,
      'location': ?location,
      'modelDescription': ?modelDescription,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'resourceMoveDetails': ?resourceMoveDetails?.toMap(),
      'serialNumber': ?serialNumber,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeZone': ?timeZone,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configuredRoleTypes: pulumi.decodeOptional(
        map['configuredRoleTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      culture: pulumi.decodeOptional(map['culture'], pulumi.decodeString),
      dataBoxEdgeDeviceStatus: pulumi.decodeOptional(
        map['dataBoxEdgeDeviceStatus'],
        pulumi.decodeString,
      ),
      dataResidency: pulumi.decodeNullableObject(
        map['dataResidency'],
        DataResidencyResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      deviceHcsVersion: pulumi.decodeOptional(
        map['deviceHcsVersion'],
        pulumi.decodeString,
      ),
      deviceLocalCapacity: pulumi.decodeOptional(
        map['deviceLocalCapacity'],
        pulumi.decodeNumber,
      ),
      deviceModel: pulumi.decodeOptional(
        map['deviceModel'],
        pulumi.decodeString,
      ),
      deviceSoftwareVersion: pulumi.decodeOptional(
        map['deviceSoftwareVersion'],
        pulumi.decodeString,
      ),
      deviceType: pulumi.decodeOptional(map['deviceType'], pulumi.decodeString),
      edgeProfile: pulumi.decodeNullableObject(
        map['edgeProfile'],
        EdgeProfileResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ResourceIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      kubernetesWorkloadProfile: pulumi.decodeOptional(
        map['kubernetesWorkloadProfile'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      modelDescription: pulumi.decodeOptional(
        map['modelDescription'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      resourceMoveDetails: pulumi.decodeNullableObject(
        map['resourceMoveDetails'],
        ResourceMoveDetailsResponse.fromMap,
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
