// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schedule for inspect job triggers.
class const GooglePrivacyDlpV2ScheduleResponse({
  /// With this option a job is started on a regular periodic basis. For example: every day (86400 seconds). A scheduled start time will be skipped if the previous execution has not ended when its scheduled time occurs. This value must be set to a time duration greater than or equal to 1 day and can be no longer than 60 days.
  required final pulumi.Input<String> recurrencePeriodDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurrencePeriodDuration': recurrencePeriodDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurrencePeriodDuration: pulumi.decodeInput(
        map['recurrencePeriodDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
