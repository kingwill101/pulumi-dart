// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_data_quality_spec_post_scan_actions_notification_report_recipients.dart';
import 'datascan_data_quality_spec_post_scan_actions_notification_report_score_threshold_trigger.dart';

class const DatascanDataQualitySpecPostScanActionsNotificationReport({
  /// This trigger is triggered whenever a scan job run ends, regardless of the result.
  final pulumi.Input<Map<String, dynamic>?>? jobEndTrigger,

  /// This trigger is triggered when the scan job itself fails, regardless of the result.
  final pulumi.Input<Map<String, dynamic>?>? jobFailureTrigger,

  /// The individuals or groups who are designated to receive notifications upon triggers.
  /// Structure is documented below.
  required final pulumi.Input<
    DatascanDataQualitySpecPostScanActionsNotificationReportRecipients
  >
  recipients,

  /// This trigger is triggered when the DQ score in the job result is less than a specified input score.
  /// Structure is documented below.
  final pulumi.Input<
    DatascanDataQualitySpecPostScanActionsNotificationReportScoreThresholdTrigger?
  >?
  scoreThresholdTrigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobEndTrigger': ?jobEndTrigger,
      'jobFailureTrigger': ?jobFailureTrigger,
      'recipients':
          pulumi.Input.mapInputValue<
            DatascanDataQualitySpecPostScanActionsNotificationReportRecipients,
            Map<String, dynamic>
          >(recipients, (value) => value.toMap()),
      'scoreThresholdTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecPostScanActionsNotificationReportScoreThresholdTrigger,
            Map<String, dynamic>
          >(scoreThresholdTrigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobEndTrigger: pulumi.decodeOptionalInput(
        map['jobEndTrigger'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      jobFailureTrigger: pulumi.decodeOptionalInput(
        map['jobFailureTrigger'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      recipients: pulumi.decodeObjectInput(
        map['recipients'],
        DatascanDataQualitySpecPostScanActionsNotificationReportRecipients
            .fromMap,
      ),
      scoreThresholdTrigger: pulumi.decodeOptionalObjectInput(
        map['scoreThresholdTrigger'],
        DatascanDataQualitySpecPostScanActionsNotificationReportScoreThresholdTrigger
            .fromMap,
      ),
    );
  }
}
