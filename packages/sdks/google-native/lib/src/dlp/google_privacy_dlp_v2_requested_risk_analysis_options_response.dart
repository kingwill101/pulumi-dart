// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_risk_analysis_job_config_response.dart';

/// Risk analysis options.
class const GooglePrivacyDlpV2RequestedRiskAnalysisOptionsResponse({
  /// The job config for the risk job.
  required final pulumi.Input<GooglePrivacyDlpV2RiskAnalysisJobConfigResponse>
  jobConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RiskAnalysisJobConfigResponse,
            Map<String, dynamic>
          >(jobConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobConfig: pulumi.decodeObjectInput(
        map['jobConfig'],
        GooglePrivacyDlpV2RiskAnalysisJobConfigResponse.fromMap,
      ),
    );
  }
}
