// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dlp_v2_get_organization_job_trigger_args_doc}
/// Arguments for getOrganizationJobTrigger.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_get_organization_job_trigger_args_doc}
class const GetOrganizationJobTriggerArgs({
  required final pulumi.Input<String> jobTriggerId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobTriggerId': jobTriggerId,
      'location': location,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobTriggerId: pulumi.decodeInput(
        map['jobTriggerId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
