// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_error_response.dart';
import 'google_privacy_dlp_v2_inspect_job_config_response.dart';
import 'google_privacy_dlp_v2_trigger_response.dart';

/// Result data returned by getOrganizationJobTrigger.
class const GetOrganizationJobTriggerResult({
  /// The creation timestamp of a triggeredJob.
  final String? createTime,

  /// User provided description (max 256 chars)
  final String? description,

  /// Display name (max 100 chars)
  final String? displayName,

  /// A stream of errors encountered when the trigger was activated. Repeated errors may result in the JobTrigger automatically being paused. Will return the last 100 errors. Whenever the JobTrigger is modified this list will be cleared.
  final List<GooglePrivacyDlpV2ErrorResponse>? errors,

  /// For inspect jobs, a snapshot of the configuration.
  final GooglePrivacyDlpV2InspectJobConfigResponse? inspectJob,

  /// The timestamp of the last time this trigger executed.
  final String? lastRunTime,

  /// Unique resource name for the triggeredJob, assigned by the service when the triggeredJob is created, for example `projects/dlp-test-project/jobTriggers/53234423`.
  final String? name,

  /// A status for this trigger.
  final String? status,

  /// A list of triggers which will be OR'ed together. Only one in the list needs to trigger for a job to be started. The list may contain only a single Schedule trigger and must have at least one object.
  final List<GooglePrivacyDlpV2TriggerResponse>? triggers,

  /// The last update timestamp of a triggeredJob.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'errors': ?switch (errors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GooglePrivacyDlpV2ErrorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'inspectJob': ?inspectJob?.toMap(),
      'lastRunTime': ?lastRunTime,
      'name': ?name,
      'status': ?status,
      'triggers': ?switch (triggers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GooglePrivacyDlpV2TriggerResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ErrorResponse.fromMap,
        ),
      ),
      inspectJob: pulumi.decodeNullableObject(
        map['inspectJob'],
        GooglePrivacyDlpV2InspectJobConfigResponse.fromMap,
      ),
      lastRunTime: pulumi.decodeOptional(
        map['lastRunTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      triggers: pulumi.decodeOptional(
        map['triggers'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2TriggerResponse.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
