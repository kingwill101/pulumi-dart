// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_gallery_application_version_args_doc}
/// Arguments for getGalleryApplicationVersion.
/// {@endtemplate}
/// {@macro pulumi_compute_get_gallery_application_version_args_doc}
class const GetGalleryApplicationVersionArgs({
  /// The expand expression to apply on the operation.
  final pulumi.Input<String?>? expand,

  /// The name of the gallery Application Definition to be retrieved.
  required final pulumi.Input<String> galleryApplicationName,

  /// The name of the gallery Application Version to be retrieved.
  required final pulumi.Input<String> galleryApplicationVersionName,

  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'galleryApplicationName': galleryApplicationName,
      'galleryApplicationVersionName': galleryApplicationVersionName,
      'galleryName': galleryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      galleryApplicationName: pulumi.decodeInput(
        map['galleryApplicationName'],
        pulumi.decodeString,
      ),
      galleryApplicationVersionName: pulumi.decodeInput(
        map['galleryApplicationVersionName'],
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
