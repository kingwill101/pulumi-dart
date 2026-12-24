// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_color_response.dart';
import 'google_privacy_dlp_v2_selected_info_types_response.dart';

/// Configuration for determining how redaction of images should occur.
class const GooglePrivacyDlpV2ImageTransformationResponse({
  /// Apply transformation to all findings not specified in other ImageTransformation's selected_info_types. Only one instance is allowed within the ImageTransformations message.
  required final pulumi.Input<Map<String, dynamic>> allInfoTypes,

  /// Apply transformation to all text that doesn't match an infoType. Only one instance is allowed within the ImageTransformations message.
  required final pulumi.Input<Map<String, dynamic>> allText,

  /// The color to use when redacting content from an image. If not specified, the default is black.
  required final pulumi.Input<GooglePrivacyDlpV2ColorResponse> redactionColor,

  /// Apply transformation to the selected info_types.
  required final pulumi.Input<GooglePrivacyDlpV2SelectedInfoTypesResponse>
  selectedInfoTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInfoTypes': allInfoTypes,
      'allText': allText,
      'redactionColor':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ColorResponse,
            Map<String, dynamic>
          >(redactionColor, (value) => value.toMap()),
      'selectedInfoTypes':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2SelectedInfoTypesResponse,
            Map<String, dynamic>
          >(selectedInfoTypes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInfoTypes: pulumi.decodeInput(
        map['allInfoTypes'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      allText: pulumi.decodeInput(
        map['allText'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      redactionColor: pulumi.decodeObjectInput(
        map['redactionColor'],
        GooglePrivacyDlpV2ColorResponse.fromMap,
      ),
      selectedInfoTypes: pulumi.decodeObjectInput(
        map['selectedInfoTypes'],
        GooglePrivacyDlpV2SelectedInfoTypesResponse.fromMap,
      ),
    );
  }
}
