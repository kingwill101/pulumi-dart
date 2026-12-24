// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_schedule.dart';

/// What event needs to occur for a new job to be started.
class const GooglePrivacyDlpV2Trigger({
  /// For use with hybrid jobs. Jobs must be manually created and finished.
  final pulumi.Input<Map<String, dynamic>?>? manual,

  /// Create a job on a repeating basis based on the elapse of time.
  final pulumi.Input<GooglePrivacyDlpV2Schedule?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manual': ?manual,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Schedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manual: pulumi.decodeOptionalInput(
        map['manual'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        GooglePrivacyDlpV2Schedule.fromMap,
      ),
    );
  }
}
