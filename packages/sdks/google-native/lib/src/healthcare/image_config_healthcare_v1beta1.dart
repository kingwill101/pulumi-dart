// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_config_text_redaction_mode_healthcare_v1beta1.dart';

/// Specifies how to handle de-identification of image pixels.
class const ImageConfigHealthcareV1beta1({
  /// Additional InfoTypes to redact in the images in addition to those used by `text_redaction_mode`. Can only be used when `text_redaction_mode` is set to `REDACT_SENSITIVE_TEXT`, `REDACT_SENSITIVE_TEXT_CLEAN_DESCRIPTORS` or `TEXT_REDACTION_MODE_UNSPECIFIED`.
  final pulumi.Input<List<String>?>? additionalInfoTypes,

  /// InfoTypes to skip redacting, overriding those used by `text_redaction_mode`. Can only be used when `text_redaction_mode` is set to `REDACT_SENSITIVE_TEXT` or `REDACT_SENSITIVE_TEXT_CLEAN_DESCRIPTORS`.
  final pulumi.Input<List<String>?>? excludeInfoTypes,

  /// Determines how to redact text from image.
  final pulumi.Input<ImageConfigTextRedactionModeHealthcareV1beta1?>?
  textRedactionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInfoTypes': ?additionalInfoTypes,
      'excludeInfoTypes': ?excludeInfoTypes,
      'textRedactionMode':
          ?pulumi.Input.mapOptionalInputValue<
            ImageConfigTextRedactionModeHealthcareV1beta1,
            String
          >(textRedactionMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInfoTypes: pulumi.decodeOptionalInput(
        map['additionalInfoTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludeInfoTypes: pulumi.decodeOptionalInput(
        map['excludeInfoTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      textRedactionMode: pulumi.decodeEnumOptionalInput(
        map['textRedactionMode'],
        ImageConfigTextRedactionModeHealthcareV1beta1.fromValue,
      ),
    );
  }
}
