// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_shared_image_gallery_get_shared_image_gallery_args_doc}
/// Arguments for getSharedImageGallery.
/// {@endtemplate}
/// {@macro pulumi_compute_get_shared_image_gallery_get_shared_image_gallery_args_doc}
class const GetSharedImageGalleryArgs({
  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group in which the Shared Image Gallery exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
