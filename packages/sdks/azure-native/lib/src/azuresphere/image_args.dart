// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuresphere_image_args_doc}
/// The set of arguments for Image.
/// {@endtemplate}
/// {@macro pulumi_azuresphere_image_args_doc}
class const ImageArgs({
  /// Name of catalog
  required final pulumi.Input<String> catalogName,

  /// Image as a UTF-8 encoded base 64 string on image create. This field contains the image URI on image reads.
  final pulumi.Input<String?>? image,

  /// Image ID
  final pulumi.Input<String?>? imageId,

  /// Image name. Use an image GUID for GA versions of the API.
  final pulumi.Input<String?>? imageName,

  /// Regional data boundary for an image
  final pulumi.Input<dynamic>? regionalDataBoundary,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogName': catalogName,
      'image': ?image,
      'imageId': ?imageId,
      'imageName': ?imageName,
      'regionalDataBoundary': ?regionalDataBoundary,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      regionalDataBoundary: pulumi.decodeOptionalInput(
        map['regionalDataBoundary'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
