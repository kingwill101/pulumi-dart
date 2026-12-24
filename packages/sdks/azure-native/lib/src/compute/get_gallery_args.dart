// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_gallery_args_doc}
/// Arguments for getGallery.
/// {@endtemplate}
/// {@macro pulumi_compute_get_gallery_args_doc}
class const GetGalleryArgs({
  /// The expand query option to apply on the operation.
  final pulumi.Input<String?>? expand,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The select expression to apply on the operation.
  final pulumi.Input<String?>? select,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'galleryName': galleryName,
      'resourceGroupName': resourceGroupName,
      'select': ?select,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      select: pulumi.decodeOptionalInput(map['select'], pulumi.decodeString),
    );
  }
}
