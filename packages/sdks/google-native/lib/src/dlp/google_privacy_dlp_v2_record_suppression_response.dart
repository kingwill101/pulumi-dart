// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_record_condition_response.dart';

/// Configuration to suppress records whose suppression conditions evaluate to true.
class const GooglePrivacyDlpV2RecordSuppressionResponse({
  /// A condition that when it evaluates to true will result in the record being evaluated to be suppressed from the transformed content.
  required final pulumi.Input<GooglePrivacyDlpV2RecordConditionResponse>
  condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RecordConditionResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GooglePrivacyDlpV2RecordConditionResponse.fromMap,
      ),
    );
  }
}
