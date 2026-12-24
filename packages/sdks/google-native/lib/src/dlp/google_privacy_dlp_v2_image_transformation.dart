// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_color.dart';
import 'google_privacy_dlp_v2_selected_info_types.dart';

/// Configuration for determining how redaction of images should occur.
class const GooglePrivacyDlpV2ImageTransformation({
  /// Apply transformation to all findings not specified in other ImageTransformation's selected_info_types. Only one instance is allowed within the ImageTransformations message.
  final pulumi.Input<Map<String, dynamic>?>? allInfoTypes,

  /// Apply transformation to all text that doesn't match an infoType. Only one instance is allowed within the ImageTransformations message.
  final pulumi.Input<Map<String, dynamic>?>? allText,

  /// The color to use when redacting content from an image. If not specified, the default is black.
  final pulumi.Input<GooglePrivacyDlpV2Color?>? redactionColor,

  /// Apply transformation to the selected info_types.
  final pulumi.Input<GooglePrivacyDlpV2SelectedInfoTypes?>? selectedInfoTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInfoTypes': ?allInfoTypes,
      'allText': ?allText,
      'redactionColor':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Color,
            Map<String, dynamic>
          >(redactionColor, (value) => value.toMap()),
      'selectedInfoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2SelectedInfoTypes,
            Map<String, dynamic>
          >(selectedInfoTypes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInfoTypes: pulumi.decodeOptionalInput(
        map['allInfoTypes'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      allText: pulumi.decodeOptionalInput(
        map['allText'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      redactionColor: pulumi.decodeOptionalObjectInput(
        map['redactionColor'],
        GooglePrivacyDlpV2Color.fromMap,
      ),
      selectedInfoTypes: pulumi.decodeOptionalObjectInput(
        map['selectedInfoTypes'],
        GooglePrivacyDlpV2SelectedInfoTypes.fromMap,
      ),
    );
  }
}
