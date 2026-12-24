// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_protection_policy_backup_plan_detail.dart';
import 'auto_protection_policy_binding_summary.dart';
import 'auto_protection_policy_criteria.dart';
import 'auto_protection_policy_policy_evaluation_summary.dart';

/// Input properties used for looking up and filtering AutoProtectionPolicy resources.
class const AutoProtectionPolicyState({
  /// The ID of the auto protection policy. This becomes the final component of the policy's resource name.
  final pulumi.Input<String?>? autoProtectionPolicyId,

  /// The backup plans to apply to the resources that match the policy's criteria. Each entry
  /// specifies a resource type and the backup plan that protects resources of that type.
  /// Currently, only one entry is supported.
  /// Structure is documented below.
  final pulumi.Input<List<AutoProtectionPolicyBackupPlanDetail>?>?
  backupPlanDetails,

  /// A summary of the scopes that the policy is applied to through bindings.
  /// Structure is documented below.
  final pulumi.Input<List<AutoProtectionPolicyBindingSummary>?>?
  bindingSummaries,

  /// The time when the auto protection policy was created.
  final pulumi.Input<String?>? createTime,

  /// The criteria that a resource must meet to be protected by the policy.
  /// Structure is documented below.
  final pulumi.Input<AutoProtectionPolicyCriteria?>? criteria,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of the auto protection policy.
  final pulumi.Input<String?>? description,

  /// The etag of the auto protection policy, used for optimistic concurrency control.
  final pulumi.Input<String?>? etag,

  /// The location of the auto protection policy.
  final pulumi.Input<String?>? location,

  /// The resource name of the auto protection policy, in the format
  /// `projects/{project}/locations/{location}/autoProtectionPolicies/{auto_protection_policy_id}`.
  final pulumi.Input<String?>? name,

  /// A summary of the last run of the job that applies the policy to matching resources.
  /// Structure is documented below.
  final pulumi.Input<List<AutoProtectionPolicyPolicyEvaluationSummary>?>?
  policyEvaluationSummaries,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The current state of the auto protection policy.
  /// Possible values are `CREATING`, `ACTIVE`, `UPDATING`, and `DELETING`.
  final pulumi.Input<String?>? state,

  /// The time when the auto protection policy was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoProtectionPolicyId': ?autoProtectionPolicyId,
      'backupPlanDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutoProtectionPolicyBackupPlanDetail>,
            List<Map<String, dynamic>>
          >(
            backupPlanDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AutoProtectionPolicyBackupPlanDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bindingSummaries':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutoProtectionPolicyBindingSummary>,
            List<Map<String, dynamic>>
          >(
            bindingSummaries,
            (value) =>
                pulumi.Input.encodeList<
                  AutoProtectionPolicyBindingSummary,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'criteria':
          ?pulumi.Input.mapOptionalInputValue<
            AutoProtectionPolicyCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'etag': ?etag,
      'location': ?location,
      'name': ?name,
      'policyEvaluationSummaries':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutoProtectionPolicyPolicyEvaluationSummary>,
            List<Map<String, dynamic>>
          >(
            policyEvaluationSummaries,
            (value) =>
                pulumi.Input.encodeList<
                  AutoProtectionPolicyPolicyEvaluationSummary,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProtectionPolicyId: pulumi.decodeOptionalInput(
        map['autoProtectionPolicyId'],
        pulumi.decodeString,
      ),
      backupPlanDetails: pulumi.decodeOptionalInput(
        map['backupPlanDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          AutoProtectionPolicyBackupPlanDetail.fromMap,
        ),
      ),
      bindingSummaries: pulumi.decodeOptionalInput(
        map['bindingSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          AutoProtectionPolicyBindingSummary.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      criteria: pulumi.decodeOptionalObjectInput(
        map['criteria'],
        AutoProtectionPolicyCriteria.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyEvaluationSummaries: pulumi.decodeOptionalInput(
        map['policyEvaluationSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          AutoProtectionPolicyPolicyEvaluationSummary.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
