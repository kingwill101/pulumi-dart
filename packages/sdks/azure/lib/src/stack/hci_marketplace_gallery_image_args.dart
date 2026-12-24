// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_marketplace_gallery_image_identifier.dart';

/// {@template pulumi_stack_hci_marketplace_gallery_image_hci_marketplace_gallery_image_args_doc}
/// The set of arguments for HciMarketplaceGalleryImage.
/// {@endtemplate}
/// {@macro pulumi_stack_hci_marketplace_gallery_image_hci_marketplace_gallery_image_args_doc}
class const HciMarketplaceGalleryImageArgs({
  /// The ID of the Custom Location where the Azure Stack HCI Marketplace Gallery Image should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> customLocationId,

  /// The hypervisor generation of the Azure Stack HCI Marketplace Gallery Image. Possible values are `V1` and `V2`. Changing this forces a new Azure Stack HCI Marketplace Gallery Image to be created.
  required final pulumi.Input<String> hypervGeneration,

  /// An `identifier` block as defined below. Changing this forces a new Azure Stack HCI Marketplace Gallery Image to be created.
  required final pulumi.Input<HciMarketplaceGalleryImageIdentifier> identifier,

  /// The Azure Region where the Azure Stack HCI Marketplace Gallery Image should exist. Changing this forces a new Azure Stack HCI Marketplace Gallery Image to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Azure Stack HCI Marketplace Gallery Image. Changing this forces a new Azure Stack HCI Marketplace Gallery Image to be created.
  final pulumi.Input<String?>? name,

  /// The Operating System type of the Azure Stack HCI Marketplace Gallery Image. Possible values are `Windows` and `Linux`. Changing this forces a new Azure Stack HCI Marketplace Gallery Image to be created.
  required final pulumi.Input<String> osType,

  /// The name of the Resource Group where the Azure Stack HCI Marketplace Gallery Image should exist. Changing this forces a new Azure Stack HCI Marketplace Gallery Image to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Azure Stack HCI Storage Path used for this Marketplace Gallery Image. Changing this forces a new Azure Stack HCI Virtual Hard Disk to be created.
  final pulumi.Input<String?>? storagePathId,

  /// A mapping of tags which should be assigned to the Azure Stack HCI Marketplace Gallery Image.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The version of the Azure Stack HCI Marketplace Gallery Image. Changing this forces a new Azure Stack HCI Marketplace Gallery Image to be created.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customLocationId': customLocationId,
      'hypervGeneration': hypervGeneration,
      'identifier':
          pulumi.Input.mapInputValue<
            HciMarketplaceGalleryImageIdentifier,
            Map<String, dynamic>
          >(identifier, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'osType': osType,
      'resourceGroupName': resourceGroupName,
      'storagePathId': ?storagePathId,
      'tags': ?tags,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customLocationId: pulumi.decodeInput(
        map['customLocationId'],
        pulumi.decodeString,
      ),
      hypervGeneration: pulumi.decodeInput(
        map['hypervGeneration'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeObjectInput(
        map['identifier'],
        HciMarketplaceGalleryImageIdentifier.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storagePathId: pulumi.decodeOptionalInput(
        map['storagePathId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
