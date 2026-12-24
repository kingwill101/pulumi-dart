// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_marketplace_gallery_image_args_doc}
/// Arguments for getMarketplaceGalleryImage.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_marketplace_gallery_image_args_doc}
class const GetMarketplaceGalleryImageArgs({
  /// Name of the marketplace gallery image
  required final pulumi.Input<String> marketplaceGalleryImageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketplaceGalleryImageName': marketplaceGalleryImageName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketplaceGalleryImageName: pulumi.decodeInput(
        map['marketplaceGalleryImageName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
