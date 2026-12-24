// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_gallery_image_args_doc}
/// Arguments for getGalleryImage.
/// {@endtemplate}
/// {@macro pulumi_compute_get_gallery_image_args_doc}
class const GetGalleryImageArgs({
  /// The name of the gallery image definition to be retrieved.
  required final pulumi.Input<String> galleryImageName,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryImageName': galleryImageName,
      'galleryName': galleryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryImageName: pulumi.decodeInput(
        map['galleryImageName'],
        pulumi.decodeString,
      ),
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
