// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_powerplatform_get_enterprise_policy_args_doc}
/// Arguments for getEnterprisePolicy.
/// {@endtemplate}
/// {@macro pulumi_powerplatform_get_enterprise_policy_args_doc}
class const GetEnterprisePolicyArgs({
  /// The EnterprisePolicy name.
  required final pulumi.Input<String> enterprisePolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enterprisePolicyName': enterprisePolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enterprisePolicyName: pulumi.decodeInput(
        map['enterprisePolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
