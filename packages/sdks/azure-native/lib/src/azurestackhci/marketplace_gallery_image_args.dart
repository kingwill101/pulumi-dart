// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'gallery_image_identifier.dart';
import 'gallery_image_version.dart';

/// {@template pulumi_azurestackhci_marketplace_gallery_image_args_doc}
/// The set of arguments for MarketplaceGalleryImage.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_marketplace_gallery_image_args_doc}
class const MarketplaceGalleryImageArgs({
  /// Datasource for the gallery image when provisioning with cloud-init [NoCloud, Azure]
  final pulumi.Input<dynamic>? cloudInitDataSource,

  /// Storage ContainerID of the storage container to be used for marketplace gallery image
  final pulumi.Input<String?>? containerId,

  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The hypervisor generation of the Virtual Machine [V1, V2]
  final pulumi.Input<dynamic>? hyperVGeneration,

  /// This is the gallery image definition identifier.
  final pulumi.Input<GalleryImageIdentifier?>? identifier,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the marketplace gallery image
  final pulumi.Input<String?>? marketplaceGalleryImageName,

  /// Operating system type that the gallery image uses [Windows, Linux]
  required final pulumi.Input<dynamic> osType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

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
      'hyperVGeneration': ?hyperVGeneration,
      'identifier':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryImageIdentifier,
            Map<String, dynamic>
          >(identifier, (value) => value.toMap()),
      'location': ?location,
      'marketplaceGalleryImageName': ?marketplaceGalleryImageName,
      'osType': osType,
      'resourceGroupName': resourceGroupName,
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
      hyperVGeneration: pulumi.decodeOptionalInput(
        map['hyperVGeneration'],
        (value) => value,
      ),
      identifier: pulumi.decodeOptionalObjectInput(
        map['identifier'],
        GalleryImageIdentifier.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      marketplaceGalleryImageName: pulumi.decodeOptionalInput(
        map['marketplaceGalleryImageName'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeInput(map['osType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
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
