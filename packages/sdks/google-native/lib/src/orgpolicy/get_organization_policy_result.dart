// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_orgpolicy_v2_alternate_policy_spec_response.dart';
import 'google_cloud_orgpolicy_v2_policy_spec_response.dart';

/// Result data returned by getOrganizationPolicy.
class const GetOrganizationPolicyResult({
  /// Deprecated.
  final GoogleCloudOrgpolicyV2AlternatePolicySpecResponse? alternate,

  /// Dry-run policy. Audit-only policy, can be used to monitor how the policy would have impacted the existing and future resources if it's enforced.
  final GoogleCloudOrgpolicyV2PolicySpecResponse? dryRunSpec,

  /// Immutable. The resource name of the policy. Must be one of the following forms, where `constraint_name` is the name of the constraint which this policy configures: * `projects/{project_number}/policies/{constraint_name}` * `folders/{folder_id}/policies/{constraint_name}` * `organizations/{organization_id}/policies/{constraint_name}` For example, `projects/123/policies/compute.disableSerialPortAccess`. Note: `projects/{project_id}/policies/{constraint_name}` is also an acceptable name for API requests, but responses will return the name using the equivalent project number.
  final String? name,

  /// Basic information about the Organization Policy.
  final GoogleCloudOrgpolicyV2PolicySpecResponse? spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternate': ?alternate?.toMap(),
      'dryRunSpec': ?dryRunSpec?.toMap(),
      'name': ?name,
      'spec': ?spec?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternate: pulumi.decodeNullableObject(
        map['alternate'],
        GoogleCloudOrgpolicyV2AlternatePolicySpecResponse.fromMap,
      ),
      dryRunSpec: pulumi.decodeNullableObject(
        map['dryRunSpec'],
        GoogleCloudOrgpolicyV2PolicySpecResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      spec: pulumi.decodeNullableObject(
        map['spec'],
        GoogleCloudOrgpolicyV2PolicySpecResponse.fromMap,
      ),
    );
  }
}
