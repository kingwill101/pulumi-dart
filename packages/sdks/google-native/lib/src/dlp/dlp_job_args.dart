// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_inspect_job_config.dart';
import 'google_privacy_dlp_v2_risk_analysis_job_config.dart';

/// {@template pulumi_dlp_v2_dlp_job_args_doc}
/// The set of arguments for DlpJob.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_dlp_job_args_doc}
class const DlpJobArgs({
  /// An inspection job scans a storage repository for InfoTypes.
  final pulumi.Input<GooglePrivacyDlpV2InspectJobConfig?>? inspectJob,

  /// The job id can contain uppercase and lowercase letters, numbers, and hyphens; that is, it must match the regular expression: `[a-zA-Z\d-_]+`. The maximum length is 100 characters. Can be empty to allow the system to generate one.
  final pulumi.Input<String?>? jobId,

  /// Deprecated. This field has no effect.
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// A risk analysis job calculates re-identification risk metrics for a BigQuery table.
  final pulumi.Input<GooglePrivacyDlpV2RiskAnalysisJobConfig?>? riskJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inspectJob':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2InspectJobConfig,
            Map<String, dynamic>
          >(inspectJob, (value) => value.toMap()),
      'jobId': ?jobId,
      'location': ?location,
      'project': ?project,
      'riskJob':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2RiskAnalysisJobConfig,
            Map<String, dynamic>
          >(riskJob, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inspectJob: pulumi.decodeOptionalObjectInput(
        map['inspectJob'],
        GooglePrivacyDlpV2InspectJobConfig.fromMap,
      ),
      jobId: pulumi.decodeOptionalInput(map['jobId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      riskJob: pulumi.decodeOptionalObjectInput(
        map['riskJob'],
        GooglePrivacyDlpV2RiskAnalysisJobConfig.fromMap,
      ),
    );
  }
}
