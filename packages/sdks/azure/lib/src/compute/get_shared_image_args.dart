// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_shared_image_get_shared_image_args_doc}
/// Arguments for getSharedImage.
/// {@endtemplate}
/// {@macro pulumi_compute_get_shared_image_get_shared_image_args_doc}
class const GetSharedImageArgs({
  /// The name of the Shared Image Gallery in which the Shared Image exists.
  required final pulumi.Input<String> galleryName,

  /// The name of the Shared Image.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group in which the Shared Image Gallery exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryName': galleryName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
