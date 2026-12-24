// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_orgpolicy_v2_alternate_policy_spec.dart';
import 'google_cloud_orgpolicy_v2_policy_spec.dart';

/// {@template pulumi_orgpolicy_v2_organization_policy_args_doc}
/// The set of arguments for OrganizationPolicy.
/// {@endtemplate}
/// {@macro pulumi_orgpolicy_v2_organization_policy_args_doc}
class const OrganizationPolicyArgs({
  /// Deprecated.
  final pulumi.Input<GoogleCloudOrgpolicyV2AlternatePolicySpec?>? alternate,

  /// Dry-run policy. Audit-only policy, can be used to monitor how the policy would have impacted the existing and future resources if it's enforced.
  final pulumi.Input<GoogleCloudOrgpolicyV2PolicySpec?>? dryRunSpec,

  /// Immutable. The resource name of the policy. Must be one of the following forms, where `constraint_name` is the name of the constraint which this policy configures: * `projects/{project_number}/policies/{constraint_name}` * `folders/{folder_id}/policies/{constraint_name}` * `organizations/{organization_id}/policies/{constraint_name}` For example, `projects/123/policies/compute.disableSerialPortAccess`. Note: `projects/{project_id}/policies/{constraint_name}` is also an acceptable name for API requests, but responses will return the name using the equivalent project number.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Basic information about the Organization Policy.
  final pulumi.Input<GoogleCloudOrgpolicyV2PolicySpec?>? spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternate':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudOrgpolicyV2AlternatePolicySpec,
            Map<String, dynamic>
          >(alternate, (value) => value.toMap()),
      'dryRunSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudOrgpolicyV2PolicySpec,
            Map<String, dynamic>
          >(dryRunSpec, (value) => value.toMap()),
      'name': ?name,
      'organizationId': organizationId,
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudOrgpolicyV2PolicySpec,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternate: pulumi.decodeOptionalObjectInput(
        map['alternate'],
        GoogleCloudOrgpolicyV2AlternatePolicySpec.fromMap,
      ),
      dryRunSpec: pulumi.decodeOptionalObjectInput(
        map['dryRunSpec'],
        GoogleCloudOrgpolicyV2PolicySpec.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      spec: pulumi.decodeOptionalObjectInput(
        map['spec'],
        GoogleCloudOrgpolicyV2PolicySpec.fromMap,
      ),
    );
  }
}
