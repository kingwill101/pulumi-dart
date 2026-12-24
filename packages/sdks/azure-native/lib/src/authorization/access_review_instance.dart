// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_review_reviewer.dart';

/// Access Review Instance.
class const AccessReviewInstance({
  /// This is the collection of backup reviewers.
  final pulumi.Input<List<AccessReviewReviewer>?>? backupReviewers,

  /// The DateTime when the review instance is scheduled to end.
  final pulumi.Input<String?>? endDateTime,

  /// This is the collection of reviewers.
  final pulumi.Input<List<AccessReviewReviewer>?>? reviewers,

  /// The DateTime when the review instance is scheduled to be start.
  final pulumi.Input<String?>? startDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupReviewers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessReviewReviewer>,
            List<Map<String, dynamic>>
          >(
            backupReviewers,
            (value) =>
                pulumi.Input.encodeList<
                  AccessReviewReviewer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endDateTime': ?endDateTime,
      'reviewers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessReviewReviewer>,
            List<Map<String, dynamic>>
          >(
            reviewers,
            (value) =>
                pulumi.Input.encodeList<
                  AccessReviewReviewer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startDateTime': ?startDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupReviewers: pulumi.decodeOptionalInput(
        map['backupReviewers'],
        (value) => pulumi.decodeObjectList(value, AccessReviewReviewer.fromMap),
      ),
      endDateTime: pulumi.decodeOptionalInput(
        map['endDateTime'],
        pulumi.decodeString,
      ),
      reviewers: pulumi.decodeOptionalInput(
        map['reviewers'],
        (value) => pulumi.decodeObjectList(value, AccessReviewReviewer.fromMap),
      ),
      startDateTime: pulumi.decodeOptionalInput(
        map['startDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
