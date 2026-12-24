// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_gallery_args_doc}
/// The set of arguments for Gallery.
/// {@endtemplate}
/// {@macro pulumi_devcenter_gallery_args_doc}
class const GalleryArgs({
  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The name of the gallery.
  final pulumi.Input<String?>? galleryName,

  /// The resource ID of the backing Azure Compute Gallery.
  required final pulumi.Input<String> galleryResourceId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterName': devCenterName,
      'galleryName': ?galleryName,
      'galleryResourceId': galleryResourceId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      galleryName: pulumi.decodeOptionalInput(
        map['galleryName'],
        pulumi.decodeString,
      ),
      galleryResourceId: pulumi.decodeInput(
        map['galleryResourceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
