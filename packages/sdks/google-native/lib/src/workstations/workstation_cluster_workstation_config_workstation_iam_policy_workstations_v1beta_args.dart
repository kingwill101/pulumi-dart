// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'audit_config_workstations_v1beta.dart';
import 'binding_workstations_v1beta.dart';

/// {@template pulumi_workstations_v1beta_workstation_cluster_workstation_config_workstation_iam_policy_workstations_v1beta_args_doc}
/// The set of arguments for WorkstationClusterWorkstationConfigWorkstationIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_workstations_v1beta_workstation_cluster_workstation_config_workstation_iam_policy_workstations_v1beta_args_doc}
class const WorkstationClusterWorkstationConfigWorkstationIamPolicyWorkstationsV1betaArgs({
  /// Specifies cloud audit logging configuration for this policy.
  final pulumi.Input<List<AuditConfigWorkstationsV1beta>?>? auditConfigs,

  /// Associates a list of `members`, or principals, with a `role`. Optionally, may specify a `condition` that determines how and when the `bindings` are applied. Each of the `bindings` must contain at least one principal. The `bindings` in a `Policy` can refer to up to 1,500 principals; up to 250 of these principals can be Google groups. Each occurrence of a principal counts towards these limits. For example, if the `bindings` grant 50 different roles to `user:alice@example.com`, and not to any other principal, then you can add another 1,450 principals to the `bindings` in the `Policy`.
  final pulumi.Input<List<BindingWorkstationsV1beta>?>? bindings,

  /// `etag` is used for optimistic concurrency control as a way to help prevent simultaneous updates of a policy from overwriting each other. It is strongly suggested that systems make use of the `etag` in the read-modify-write cycle to perform policy updates in order to avoid race conditions: An `etag` is returned in the response to `getIamPolicy`, and systems are expected to put that etag in the request to `setIamPolicy` to ensure that their change will be applied to the same version of the policy. **Important:** If you use IAM Conditions, you must include the `etag` field whenever you call `setIamPolicy`. If you omit this field, then IAM allows you to overwrite a version `3` policy with a version `1` policy, and all of the conditions in the version `3` policy are lost.
  final pulumi.Input<String?>? etag,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// OPTIONAL: A FieldMask specifying which fields of the policy to modify. Only the fields in the mask will be modified. If no mask is provided, the following default mask is used: `paths: "bindings, etag"`
  final pulumi.Input<String?>? updateMask,

  /// Specifies the format of the policy. Valid values are `0`, `1`, and `3`. Requests that specify an invalid value are rejected. Any operation that affects conditional role bindings must specify version `3`. This requirement applies to the following operations: * Getting a policy that includes a conditional role binding * Adding a conditional role binding to a policy * Changing a conditional role binding in a policy * Removing any role binding, with or without a condition, from a policy that includes conditions **Important:** If you use IAM Conditions, you must include the `etag` field whenever you call `setIamPolicy`. If you omit this field, then IAM allows you to overwrite a version `3` policy with a version `1` policy, and all of the conditions in the version `3` policy are lost. If a policy does not include any conditions, operations on that policy may specify any valid version or leave the field unset. To learn which resources support conditions in their IAM policies, see the [IAM documentation](https://cloud.google.com/iam/help/conditions/resource-policies).
  final pulumi.Input<int?>? version,
  required final pulumi.Input<String> workstationClusterId,
  required final pulumi.Input<String> workstationConfigId,
  required final pulumi.Input<String> workstationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuditConfigWorkstationsV1beta>,
            List<Map<String, dynamic>>
          >(
            auditConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AuditConfigWorkstationsV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<BindingWorkstationsV1beta>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) =>
                pulumi.Input.encodeList<
                  BindingWorkstationsV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': ?etag,
      'location': ?location,
      'project': ?project,
      'updateMask': ?updateMask,
      'version': ?version,
      'workstationClusterId': workstationClusterId,
      'workstationConfigId': workstationConfigId,
      'workstationId': workstationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditConfigs: pulumi.decodeOptionalInput(
        map['auditConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AuditConfigWorkstationsV1beta.fromMap,
        ),
      ),
      bindings: pulumi.decodeOptionalInput(
        map['bindings'],
        (value) =>
            pulumi.decodeObjectList(value, BindingWorkstationsV1beta.fromMap),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      updateMask: pulumi.decodeOptionalInput(
        map['updateMask'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
      workstationClusterId: pulumi.decodeInput(
        map['workstationClusterId'],
        pulumi.decodeString,
      ),
      workstationConfigId: pulumi.decodeInput(
        map['workstationConfigId'],
        pulumi.decodeString,
      ),
      workstationId: pulumi.decodeInput(
        map['workstationId'],
        pulumi.decodeString,
      ),
    );
  }
}
