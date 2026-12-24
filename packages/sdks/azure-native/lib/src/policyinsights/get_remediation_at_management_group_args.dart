// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policyinsights_get_remediation_at_management_group_args_doc}
/// Arguments for getRemediationAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_get_remediation_at_management_group_args_doc}
class const GetRemediationAtManagementGroupArgs({
  /// Management group ID.
  required final pulumi.Input<String> managementGroupId,

  /// The namespace for Microsoft Management RP; only "Microsoft.Management" is allowed.
  required final pulumi.Input<String> managementGroupsNamespace,

  /// The name of the remediation.
  required final pulumi.Input<String> remediationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
      'managementGroupsNamespace': managementGroupsNamespace,
      'remediationName': remediationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      managementGroupsNamespace: pulumi.decodeInput(
        map['managementGroupsNamespace'],
        pulumi.decodeString,
      ),
      remediationName: pulumi.decodeInput(
        map['remediationName'],
        pulumi.decodeString,
      ),
    );
  }
}
