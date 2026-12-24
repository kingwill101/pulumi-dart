// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_inspect_job_config_response.dart';
import 'google_privacy_dlp_v2_inspect_template_response.dart';

/// Snapshot of the inspection configuration.
class const GooglePrivacyDlpV2RequestedOptionsResponse({
  /// Inspect config.
  required final pulumi.Input<GooglePrivacyDlpV2InspectJobConfigResponse>
  jobConfig,

  /// If run with an InspectTemplate, a snapshot of its state at the time of this run.
  required final pulumi.Input<GooglePrivacyDlpV2InspectTemplateResponse>
  snapshotInspectTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2InspectJobConfigResponse,
            Map<String, dynamic>
          >(jobConfig, (value) => value.toMap()),
      'snapshotInspectTemplate':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2InspectTemplateResponse,
            Map<String, dynamic>
          >(snapshotInspectTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobConfig: pulumi.decodeObjectInput(
        map['jobConfig'],
        GooglePrivacyDlpV2InspectJobConfigResponse.fromMap,
      ),
      snapshotInspectTemplate: pulumi.decodeObjectInput(
        map['snapshotInspectTemplate'],
        GooglePrivacyDlpV2InspectTemplateResponse.fromMap,
      ),
    );
  }
}
