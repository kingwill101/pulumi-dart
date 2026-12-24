// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_gallery_in_vmaccess_control_profile_args_doc}
/// Arguments for getGalleryInVMAccessControlProfile.
/// {@endtemplate}
/// {@macro pulumi_compute_get_gallery_in_vmaccess_control_profile_args_doc}
class const GetGalleryInVMAccessControlProfileArgs({
  /// The name of the Shared Image Gallery.
  required final pulumi.Input<String> galleryName,

  /// The name of the gallery inVMAccessControlProfile to be retrieved.
  required final pulumi.Input<String> inVMAccessControlProfileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryName': galleryName,
      'inVMAccessControlProfileName': inVMAccessControlProfileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      inVMAccessControlProfileName: pulumi.decodeInput(
        map['inVMAccessControlProfileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
