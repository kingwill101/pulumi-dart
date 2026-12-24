// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value.dart';

/// Replace each input value with a given `Value`.
class const GooglePrivacyDlpV2ReplaceValueConfig({
  /// Value to replace it with.
  final pulumi.Input<GooglePrivacyDlpV2Value?>? newValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newValue':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Value,
            Map<String, dynamic>
          >(newValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newValue: pulumi.decodeOptionalObjectInput(
        map['newValue'],
        GooglePrivacyDlpV2Value.fromMap,
      ),
    );
  }
}
