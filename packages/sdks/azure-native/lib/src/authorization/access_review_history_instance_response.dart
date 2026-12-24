// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Access Review History Definition Instance.
class const AccessReviewHistoryInstanceResponse({
  /// The display name for the parent history definition.
  final pulumi.Input<String?>? displayName,

  /// Uri which can be used to retrieve review history data. To generate this Uri, generateDownloadUri() must be called for a specific accessReviewHistoryDefinitionInstance. The link expires after a 24 hour period. Callers can see the expiration date time by looking at the 'se' parameter in the generated uri.
  required final pulumi.Input<String> downloadUri,

  /// Date time when history data report expires and the associated data is deleted.
  final pulumi.Input<String?>? expiration,

  /// Date time when the history data report is scheduled to be generated.
  final pulumi.Input<String?>? fulfilledDateTime,

  /// The access review history definition instance id.
  required final pulumi.Input<String> id,

  /// The access review history definition instance unique id.
  required final pulumi.Input<String> name,

  /// Date time used when selecting review data, all reviews included in data end on or before this date. For use only with one-time/non-recurring reports.
  final pulumi.Input<String?>? reviewHistoryPeriodEndDateTime,

  /// Date time used when selecting review data, all reviews included in data start on or after this date. For use only with one-time/non-recurring reports.
  final pulumi.Input<String?>? reviewHistoryPeriodStartDateTime,

  /// Date time when the history data report is scheduled to be generated.
  final pulumi.Input<String?>? runDateTime,

  /// Status of the requested review history instance data. This is either requested, in-progress, done or error. The state transitions are as follows - Requested -&gt; InProgress -&gt; Done -&gt; Expired
  required final pulumi.Input<String> status,

  /// The resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'downloadUri': downloadUri,
      'expiration': ?expiration,
      'fulfilledDateTime': ?fulfilledDateTime,
      'id': id,
      'name': name,
      'reviewHistoryPeriodEndDateTime': ?reviewHistoryPeriodEndDateTime,
      'reviewHistoryPeriodStartDateTime': ?reviewHistoryPeriodStartDateTime,
      'runDateTime': ?runDateTime,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      downloadUri: pulumi.decodeInput(map['downloadUri'], pulumi.decodeString),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      fulfilledDateTime: pulumi.decodeOptionalInput(
        map['fulfilledDateTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
