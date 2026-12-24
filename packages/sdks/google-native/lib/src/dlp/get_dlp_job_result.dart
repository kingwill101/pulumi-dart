// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_action_details_response.dart';
import 'google_privacy_dlp_v2_analyze_data_source_risk_details_response.dart';
import 'google_privacy_dlp_v2_error_response.dart';
import 'google_privacy_dlp_v2_inspect_data_source_details_response.dart';

/// Result data returned by getDlpJob.
class const GetDlpJobResult({
  /// Events that should occur after the job has completed.
  final List<GooglePrivacyDlpV2ActionDetailsResponse>? actionDetails,

  /// Time when the job was created.
  final String? createTime,

  /// Time when the job finished.
  final String? endTime,

  /// A stream of errors encountered running the job.
  final List<GooglePrivacyDlpV2ErrorResponse>? errors,

  /// Results from inspecting a data source.
  final GooglePrivacyDlpV2InspectDataSourceDetailsResponse? inspectDetails,

  /// If created by a job trigger, the resource name of the trigger that instantiated the job.
  final String? jobTriggerName,

  /// Time when the job was last modified by the system.
  final String? lastModified,

  /// The server-assigned name.
  final String? name,

  /// Results from analyzing risk of a data source.
  final GooglePrivacyDlpV2AnalyzeDataSourceRiskDetailsResponse? riskDetails,

  /// Time when the job started.
  final String? startTime,

  /// State of a job.
  final String? state,

  /// The type of job.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionDetails': ?switch (actionDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GooglePrivacyDlpV2ActionDetailsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'endTime': ?endTime,
      'errors': ?switch (errors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GooglePrivacyDlpV2ErrorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'inspectDetails': ?inspectDetails?.toMap(),
      'jobTriggerName': ?jobTriggerName,
      'lastModified': ?lastModified,
      'name': ?name,
      'riskDetails': ?riskDetails?.toMap(),
      'startTime': ?startTime,
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionDetails: pulumi.decodeOptional(
        map['actionDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ActionDetailsResponse.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ErrorResponse.fromMap,
        ),
      ),
      inspectDetails: pulumi.decodeNullableObject(
        map['inspectDetails'],
        GooglePrivacyDlpV2InspectDataSourceDetailsResponse.fromMap,
      ),
      jobTriggerName: pulumi.decodeOptional(
        map['jobTriggerName'],
        pulumi.decodeString,
      ),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      riskDetails: pulumi.decodeNullableObject(
        map['riskDetails'],
        GooglePrivacyDlpV2AnalyzeDataSourceRiskDetailsResponse.fromMap,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
