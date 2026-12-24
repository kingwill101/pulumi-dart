// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'gallery_image_identifier.dart';
import 'gallery_image_version.dart';

/// {@template pulumi_azurestackhci_gallery_image_args_doc}
/// The set of arguments for GalleryImage.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_gallery_image_args_doc}
class const GalleryImageArgs({
  /// Datasource for the gallery image when provisioning with cloud-init [NoCloud, Azure]
  final pulumi.Input<dynamic>? cloudInitDataSource,

  /// Storage ContainerID of the storage container to be used for gallery image
  final pulumi.Input<String?>? containerId,

  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Name of the gallery image
  final pulumi.Input<String?>? galleryImageName,

  /// The hypervisor generation of the Virtual Machine [V1, V2]
  final pulumi.Input<dynamic>? hyperVGeneration,

  /// This is the gallery image definition identifier.
  final pulumi.Input<GalleryImageIdentifier?>? identifier,

  /// location of the image the gallery image should be created from
  final pulumi.Input<String?>? imagePath,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Operating system type that the gallery image uses [Windows, Linux]
  required final pulumi.Input<dynamic> osType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource ID of the source virtual machine from whose OS disk the gallery image is created.
  final pulumi.Input<String?>? sourceVirtualMachineId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies information about the gallery image version that you want to create or update.
  final pulumi.Input<GalleryImageVersion?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudInitDataSource': ?cloudInitDataSource,
      'containerId': ?containerId,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'galleryImageName': ?galleryImageName,
      'hyperVGeneration': ?hyperVGeneration,
      'identifier':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryImageIdentifier,
            Map<String, dynamic>
          >(identifier, (value) => value.toMap()),
      'imagePath': ?imagePath,
      'location': ?location,
      'osType': osType,
      'resourceGroupName': resourceGroupName,
      'sourceVirtualMachineId': ?sourceVirtualMachineId,
      'tags': ?tags,
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryImageVersion,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudInitDataSource: pulumi.decodeOptionalInput(
        map['cloudInitDataSource'],
        (value) => value,
      ),
      containerId: pulumi.decodeOptionalInput(
        map['containerId'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      galleryImageName: pulumi.decodeOptionalInput(
        map['galleryImageName'],
        pulumi.decodeString,
      ),
      hyperVGeneration: pulumi.decodeOptionalInput(
        map['hyperVGeneration'],
        (value) => value,
      ),
      identifier: pulumi.decodeOptionalObjectInput(
        map['identifier'],
        GalleryImageIdentifier.fromMap,
      ),
      imagePath: pulumi.decodeOptionalInput(
        map['imagePath'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeInput(map['osType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceVirtualMachineId: pulumi.decodeOptionalInput(
        map['sourceVirtualMachineId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        GalleryImageVersion.fromMap,
      ),
    );
  }
}
