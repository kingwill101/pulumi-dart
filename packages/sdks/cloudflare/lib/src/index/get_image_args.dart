// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_image_get_image_args_doc}
/// Arguments for getImage.
/// {@endtemplate}
/// {@macro pulumi_index_get_image_get_image_args_doc}
class const GetImageArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Image unique identifier.
  required final pulumi.Input<String> imageId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'imageId': imageId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      imageId: pulumi.decodeInput(map['imageId'], pulumi.decodeString),
    );
  }
}
