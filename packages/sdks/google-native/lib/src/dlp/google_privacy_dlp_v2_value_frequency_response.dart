// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value_response.dart';

/// A value of a field, including its frequency.
class const GooglePrivacyDlpV2ValueFrequencyResponse({
  /// How many times the value is contained in the field.
  required final pulumi.Input<String> count,

  /// A value contained in the field in question.
  required final pulumi.Input<GooglePrivacyDlpV2ValueResponse> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'value':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ValueResponse,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        GooglePrivacyDlpV2ValueResponse.fromMap,
      ),
    );
  }
}
