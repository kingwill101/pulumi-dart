// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_config_text_redaction_mode.dart';

/// Specifies how to handle de-identification of image pixels.
class const ImageConfig({
  /// Determines how to redact text from image.
  final pulumi.Input<ImageConfigTextRedactionMode?>? textRedactionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'textRedactionMode':
          ?pulumi.Input.mapOptionalInputValue<
            ImageConfigTextRedactionMode,
            String
          >(textRedactionMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      textRedactionMode: pulumi.decodeEnumOptionalInput(
        map['textRedactionMode'],
        ImageConfigTextRedactionMode.fromValue,
      ),
    );
  }
}
