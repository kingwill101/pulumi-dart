// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_management_group_policy_exemption_group_policy_exemption_args_doc}
/// The set of arguments for GroupPolicyExemption.
/// {@endtemplate}
/// {@macro pulumi_management_group_policy_exemption_group_policy_exemption_args_doc}
class const GroupPolicyExemptionArgs({
  /// A description to use for this Policy Exemption.
  final pulumi.Input<String?>? description,

  /// A friendly display name to use for this Policy Exemption.
  final pulumi.Input<String?>? displayName,

  /// The category of this policy exemption. Possible values are `Waiver` and `Mitigated`.
  required final pulumi.Input<String> exemptionCategory,

  /// The expiration date and time in UTC ISO 8601 format of this policy exemption.
  final pulumi.Input<String?>? expiresOn,

  /// The Management Group ID where the Policy Exemption should be applied. Changing this forces a new resource to be created.
  required final pulumi.Input<String> managementGroupId,

  /// The metadata for this policy exemption. This is a JSON string representing additional metadata that should be stored with the policy exemption.
  final pulumi.Input<String?>? metadata,

  /// The name of the Policy Exemption. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Policy Assignment to be exempted at the specified Scope.
  required final pulumi.Input<String> policyAssignmentId,

  /// The policy definition reference ID list when the associated policy assignment is an assignment of a policy set definition.
  final pulumi.Input<List<String>?>? policyDefinitionReferenceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'exemptionCategory': exemptionCategory,
      'expiresOn': ?expiresOn,
      'managementGroupId': managementGroupId,
      'metadata': ?metadata,
      'name': ?name,
      'policyAssignmentId': policyAssignmentId,
      'policyDefinitionReferenceIds': ?policyDefinitionReferenceIds,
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
      exemptionCategory: pulumi.decodeInput(
        map['exemptionCategory'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyAssignmentId: pulumi.decodeInput(
        map['policyAssignmentId'],
        pulumi.decodeString,
      ),
      policyDefinitionReferenceIds: pulumi.decodeOptionalInput(
        map['policyDefinitionReferenceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
