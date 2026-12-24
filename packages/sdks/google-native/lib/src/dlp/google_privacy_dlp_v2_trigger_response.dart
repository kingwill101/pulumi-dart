// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_schedule_response.dart';

/// What event needs to occur for a new job to be started.
class const GooglePrivacyDlpV2TriggerResponse({
  /// For use with hybrid jobs. Jobs must be manually created and finished.
  required final pulumi.Input<Map<String, dynamic>> manual,

  /// Create a job on a repeating basis based on the elapse of time.
  required final pulumi.Input<GooglePrivacyDlpV2ScheduleResponse> schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manual': manual,
      'schedule':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ScheduleResponse,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manual: pulumi.decodeInput(
        map['manual'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        GooglePrivacyDlpV2ScheduleResponse.fromMap,
      ),
    );
  }
}
