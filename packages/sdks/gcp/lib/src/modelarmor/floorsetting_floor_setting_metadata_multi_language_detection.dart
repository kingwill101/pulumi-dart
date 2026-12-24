// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FloorsettingFloorSettingMetadataMultiLanguageDetection({
  /// If true, multi language detection will be enabled.
  required final pulumi.Input<bool> enableMultiLanguageDetection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMultiLanguageDetection': enableMultiLanguageDetection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMultiLanguageDetection: pulumi.decodeInput(
        map['enableMultiLanguageDetection'],
        pulumi.decodeBool,
      ),
    );
  }
}
