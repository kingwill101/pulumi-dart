// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_error_detail.dart';

class const PreventionContentPolicyError({
  /// (Output)
  /// A list of messages that carry the error details.
  final pulumi.Input<List<PreventionContentPolicyErrorDetail>?>? details,

  /// (Output)
  /// Additional information about the error.
  final pulumi.Input<String?>? extraInfo,

  /// (Output)
  /// The times the error occurred. List includes the oldest timestamp and the last 9 timestamps.
  final pulumi.Input<List<String>?>? timestamps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionContentPolicyErrorDetail>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyErrorDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extraInfo': ?extraInfo,
      'timestamps': ?timestamps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyErrorDetail.fromMap,
        ),
      ),
      extraInfo: pulumi.decodeOptionalInput(
        map['extraInfo'],
        pulumi.decodeString,
      ),
      timestamps: pulumi.decodeOptionalInput(
        map['timestamps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
