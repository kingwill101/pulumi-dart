// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_images_get_images_args_doc}
/// Arguments for getImages.
/// {@endtemplate}
/// {@macro pulumi_compute_get_images_get_images_args_doc}
class const GetImagesArgs({
  /// The name of the Resource Group in which the Image exists.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to filter the list of images against.
  final pulumi.Input<Map<String, String>?>? tagsFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'tagsFilter': ?tagsFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
