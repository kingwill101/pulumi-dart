// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_inspect_job_config.dart';
import 'google_privacy_dlp_v2_trigger.dart';
import 'organization_job_trigger_status.dart';

/// {@template pulumi_dlp_v2_organization_job_trigger_args_doc}
/// The set of arguments for OrganizationJobTrigger.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_organization_job_trigger_args_doc}
class const OrganizationJobTriggerArgs({
  /// User provided description (max 256 chars)
  final pulumi.Input<String?>? description,

  /// Display name (max 100 chars)
  final pulumi.Input<String?>? displayName,

  /// For inspect jobs, a snapshot of the configuration.
  final pulumi.Input<GooglePrivacyDlpV2InspectJobConfig?>? inspectJob,

  /// Deprecated. This field has no effect.
  final pulumi.Input<String?>? location,

  /// Unique resource name for the triggeredJob, assigned by the service when the triggeredJob is created, for example `projects/dlp-test-project/jobTriggers/53234423`.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// A status for this trigger.
  required final pulumi.Input<OrganizationJobTriggerStatus> status,

  /// The trigger id can contain uppercase and lowercase letters, numbers, and hyphens; that is, it must match the regular expression: `[a-zA-Z\d-_]+`. The maximum length is 100 characters. Can be empty to allow the system to generate one.
  final pulumi.Input<String?>? triggerId,

  /// A list of triggers which will be OR'ed together. Only one in the list needs to trigger for a job to be started. The list may contain only a single Schedule trigger and must have at least one object.
  final pulumi.Input<List<GooglePrivacyDlpV2Trigger>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'inspectJob':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2InspectJobConfig,
            Map<String, dynamic>
          >(inspectJob, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'organizationId': organizationId,
      'status':
          pulumi.Input.mapInputValue<OrganizationJobTriggerStatus, String>(
            status,
            (value) => value.wireValue,
          ),
      'triggerId': ?triggerId,
      'triggers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2Trigger>,
            List<Map<String, dynamic>>
          >(
            triggers,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2Trigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      inspectJob: pulumi.decodeOptionalObjectInput(
        map['inspectJob'],
        GooglePrivacyDlpV2InspectJobConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeEnumInput(
        map['status'],
        OrganizationJobTriggerStatus.fromValue,
      ),
      triggerId: pulumi.decodeOptionalInput(
        map['triggerId'],
        pulumi.decodeString,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) =>
            pulumi.decodeObjectList(value, GooglePrivacyDlpV2Trigger.fromMap),
      ),
    );
  }
}
