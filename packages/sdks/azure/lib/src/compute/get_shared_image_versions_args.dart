// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_shared_image_versions_get_shared_image_versions_args_doc}
/// Arguments for getSharedImageVersions.
/// {@endtemplate}
/// {@macro pulumi_compute_get_shared_image_versions_get_shared_image_versions_args_doc}
class const GetSharedImageVersionsArgs({
  /// The name of the Shared Image in which the Shared Image exists.
  required final pulumi.Input<String> galleryName,

  /// The name of the Shared Image in which this Version exists.
  required final pulumi.Input<String> imageName,

  /// The name of the Resource Group in which the Shared Image Gallery exists.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to filter the list of images against.
  final pulumi.Input<Map<String, String>?>? tagsFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryName': galleryName,
      'imageName': imageName,
      'resourceGroupName': resourceGroupName,
      'tagsFilter': ?tagsFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tagsFilter: pulumi.decodeOptionalInput(
        map['tagsFilter'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
