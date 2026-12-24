// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'floorsetting_floor_setting_metadata_multi_language_detection.dart';

class const FloorsettingFloorSettingMetadata({
  /// Metadata for multi language detection.
  /// Structure is documented below.
  final pulumi.Input<FloorsettingFloorSettingMetadataMultiLanguageDetection?>?
  multiLanguageDetection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiLanguageDetection':
          ?pulumi.Input.mapOptionalInputValue<
            FloorsettingFloorSettingMetadataMultiLanguageDetection,
            Map<String, dynamic>
          >(multiLanguageDetection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multiLanguageDetection: pulumi.decodeOptionalObjectInput(
        map['multiLanguageDetection'],
        FloorsettingFloorSettingMetadataMultiLanguageDetection.fromMap,
      ),
    );
  }
}
