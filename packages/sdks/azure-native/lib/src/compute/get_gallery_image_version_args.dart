// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_gallery_image_version_args_doc}
/// Arguments for getGalleryImageVersion.
/// {@endtemplate}
/// {@macro pulumi_compute_get_gallery_image_version_args_doc}
class const GetGalleryImageVersionArgs({
  /// The expand expression to apply on the operation.
  final pulumi.Input<String?>? expand,

  /// The name of the gallery image definition to be retrieved.
  required final pulumi.Input<String> galleryImageName,

  /// The name of the gallery image version to be retrieved.
  required final pulumi.Input<String> galleryImageVersionName,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'galleryImageName': galleryImageName,
      'galleryImageVersionName': galleryImageVersionName,
      'galleryName': galleryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      galleryImageName: pulumi.decodeInput(
        map['galleryImageName'],
        pulumi.decodeString,
      ),
      galleryImageVersionName: pulumi.decodeInput(
        map['galleryImageVersionName'],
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
