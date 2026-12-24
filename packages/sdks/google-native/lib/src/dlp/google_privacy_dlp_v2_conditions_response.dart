// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_condition_response.dart';

/// A collection of conditions.
class const GooglePrivacyDlpV2ConditionsResponse({
  /// A collection of conditions.
  required final pulumi.Input<List<GooglePrivacyDlpV2ConditionResponse>>
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ConditionResponse.fromMap,
        ),
      ),
    );
  }
}
