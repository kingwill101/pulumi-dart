// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_gallery_script_version_args_doc}
/// Arguments for getGalleryScriptVersion.
/// {@endtemplate}
/// {@macro pulumi_compute_get_gallery_script_version_args_doc}
class const GetGalleryScriptVersionArgs({
  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The name of the gallery Script Definition to be retrieved.
  required final pulumi.Input<String> galleryScriptName,

  /// The name of the gallery Script Version to be retrieved.
  required final pulumi.Input<String> galleryScriptVersionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryName': galleryName,
      'galleryScriptName': galleryScriptName,
      'galleryScriptVersionName': galleryScriptVersionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      galleryScriptName: pulumi.decodeInput(
        map['galleryScriptName'],
        pulumi.decodeString,
      ),
      galleryScriptVersionName: pulumi.decodeInput(
        map['galleryScriptVersionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
