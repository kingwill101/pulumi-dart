// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an image source that is a managed image in customer subscription. This image must reside in the same subscription and region as the Image Builder template.
class const ImageTemplateManagedImageSourceResponse({
  /// ARM resource id of the managed image in customer subscription
  required final pulumi.Input<String> imageId,

  /// Specifies the type of source image you want to start with.
  /// Expected value is 'ManagedImage'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageId': imageId, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageId: pulumi.decodeInput(map['imageId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
