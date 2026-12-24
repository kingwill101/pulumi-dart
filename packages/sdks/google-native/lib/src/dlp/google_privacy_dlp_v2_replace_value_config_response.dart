// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value_response.dart';

/// Replace each input value with a given `Value`.
class const GooglePrivacyDlpV2ReplaceValueConfigResponse({
  /// Value to replace it with.
  required final pulumi.Input<GooglePrivacyDlpV2ValueResponse> newValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newValue':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ValueResponse,
            Map<String, dynamic>
          >(newValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newValue: pulumi.decodeObjectInput(
        map['newValue'],
        GooglePrivacyDlpV2ValueResponse.fromMap,
      ),
    );
  }
}
