// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Access Review History Definition Instance.
class const AccessReviewHistoryInstance({
  /// The display name for the parent history definition.
  final pulumi.Input<String?>? displayName,

  /// Date time when history data report expires and the associated data is deleted.
  final pulumi.Input<String?>? expiration,

  /// Date time when the history data report is scheduled to be generated.
  final pulumi.Input<String?>? fulfilledDateTime,

  /// Date time used when selecting review data, all reviews included in data end on or before this date. For use only with one-time/non-recurring reports.
  final pulumi.Input<String?>? reviewHistoryPeriodEndDateTime,

  /// Date time used when selecting review data, all reviews included in data start on or after this date. For use only with one-time/non-recurring reports.
  final pulumi.Input<String?>? reviewHistoryPeriodStartDateTime,

  /// Date time when the history data report is scheduled to be generated.
  final pulumi.Input<String?>? runDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'expiration': ?expiration,
      'fulfilledDateTime': ?fulfilledDateTime,
      'reviewHistoryPeriodEndDateTime': ?reviewHistoryPeriodEndDateTime,
      'reviewHistoryPeriodStartDateTime': ?reviewHistoryPeriodStartDateTime,
      'runDateTime': ?runDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      fulfilledDateTime: pulumi.decodeOptionalInput(
        map['fulfilledDateTime'],
        pulumi.decodeString,
      ),
      reviewHistoryPeriodEndDateTime: pulumi.decodeOptionalInput(
        map['reviewHistoryPeriodEndDateTime'],
        pulumi.decodeString,
      ),
      reviewHistoryPeriodStartDateTime: pulumi.decodeOptionalInput(
        map['reviewHistoryPeriodStartDateTime'],
        pulumi.decodeString,
      ),
      runDateTime: pulumi.decodeOptionalInput(
        map['runDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
