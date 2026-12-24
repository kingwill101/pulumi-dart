// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The image response message.
class const GoogleCloudDialogflowV2beta1IntentMessageImageResponse({
  /// A text description of the image to be used for accessibility, e.g., screen readers. Required if image_uri is set for CarouselSelect.
  required final pulumi.Input<String> accessibilityText,

  /// Optional. The public URI to an image file.
  required final pulumi.Input<String> imageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessibilityText': accessibilityText,
      'imageUri': imageUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessibilityText: pulumi.decodeInput(
        map['accessibilityText'],
        pulumi.decodeString,
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
    );
  }
}
