// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'gallery_image_identifier_response.dart';
import 'gallery_image_status_response.dart';
import 'gallery_image_version_response.dart';
import 'system_data_response.dart';

/// Result data returned by getGalleryImage.
class const GetGalleryImageResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Datasource for the gallery image when provisioning with cloud-init [NoCloud, Azure]
  final String? cloudInitDataSource,

  /// Storage ContainerID of the storage container to be used for gallery image
  final String? containerId,

  /// The extendedLocation of the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// The hypervisor generation of the Virtual Machine [V1, V2]
  final String? hyperVGeneration,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// This is the gallery image definition identifier.
  final GalleryImageIdentifierResponse? identifier,

  /// location of the image the gallery image should be created from
  final String? imagePath,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Operating system type that the gallery image uses [Windows, Linux]
  final String? osType,

  /// Provisioning state of the gallery image.
  final String? provisioningState,

  /// Resource ID of the source virtual machine from whose OS disk the gallery image is created.
  final String? sourceVirtualMachineId,

  /// The observed state of gallery images
  final GalleryImageStatusResponse? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Specifies information about the gallery image version that you want to create or update.
  final GalleryImageVersionResponse? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cloudInitDataSource': ?cloudInitDataSource,
      'containerId': ?containerId,
      'extendedLocation': ?extendedLocation?.toMap(),
      'hyperVGeneration': ?hyperVGeneration,
      'id': ?id,
      'identifier': ?identifier?.toMap(),
      'imagePath': ?imagePath,
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'provisioningState': ?provisioningState,
      'sourceVirtualMachineId': ?sourceVirtualMachineId,
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cloudInitDataSource: pulumi.decodeOptional(
        map['cloudInitDataSource'],
        pulumi.decodeString,
      ),
      containerId: pulumi.decodeOptional(
        map['containerId'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hyperVGeneration: pulumi.decodeOptional(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifier: pulumi.decodeNullableObject(
        map['identifier'],
        GalleryImageIdentifierResponse.fromMap,
      ),
      imagePath: pulumi.decodeOptional(map['imagePath'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceVirtualMachineId: pulumi.decodeOptional(
        map['sourceVirtualMachineId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        GalleryImageStatusResponse.fromMap,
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
      version: pulumi.decodeNullableObject(
        map['version'],
        GalleryImageVersionResponse.fromMap,
      ),
    );
  }
}
