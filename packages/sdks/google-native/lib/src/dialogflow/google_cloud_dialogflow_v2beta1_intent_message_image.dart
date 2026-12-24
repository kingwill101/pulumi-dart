// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The image response message.
class const GoogleCloudDialogflowV2beta1IntentMessageImage({
  /// A text description of the image to be used for accessibility, e.g., screen readers. Required if image_uri is set for CarouselSelect.
  final pulumi.Input<String?>? accessibilityText,

  /// Optional. The public URI to an image file.
  final pulumi.Input<String?>? imageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessibilityText': ?accessibilityText,
      'imageUri': ?imageUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessibilityText: pulumi.decodeOptionalInput(
        map['accessibilityText'],
        pulumi.decodeString,
      ),
      imageUri: pulumi.decodeOptionalInput(
        map['imageUri'],
        pulumi.decodeString,
      ),
    );
  }
}
