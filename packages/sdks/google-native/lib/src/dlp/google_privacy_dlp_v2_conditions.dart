// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_condition.dart';

/// A collection of conditions.
class const GooglePrivacyDlpV2Conditions({
  /// A collection of conditions.
  final pulumi.Input<List<GooglePrivacyDlpV2Condition>?>? conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2Condition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2Condition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, GooglePrivacyDlpV2Condition.fromMap),
      ),
    );
  }
}
