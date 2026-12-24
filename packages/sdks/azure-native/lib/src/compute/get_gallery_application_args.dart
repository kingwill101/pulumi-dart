// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_gallery_application_args_doc}
/// Arguments for getGalleryApplication.
/// {@endtemplate}
/// {@macro pulumi_compute_get_gallery_application_args_doc}
class const GetGalleryApplicationArgs({
  /// The name of the gallery Application Definition to be retrieved.
  required final pulumi.Input<String> galleryApplicationName,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryApplicationName': galleryApplicationName,
      'galleryName': galleryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryApplicationName: pulumi.decodeInput(
        map['galleryApplicationName'],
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
