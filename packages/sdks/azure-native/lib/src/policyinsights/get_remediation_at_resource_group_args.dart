// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policyinsights_get_remediation_at_resource_group_args_doc}
/// Arguments for getRemediationAtResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_get_remediation_at_resource_group_args_doc}
class const GetRemediationAtResourceGroupArgs({
  /// The name of the remediation.
  required final pulumi.Input<String> remediationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'remediationName': remediationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remediationName: pulumi.decodeInput(
        map['remediationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
