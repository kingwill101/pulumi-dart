// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_policy_restriction_args_doc}
/// Arguments for getPolicyRestriction.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_policy_restriction_args_doc}
class const GetPolicyRestrictionArgs({
  /// Policy restrictions after an entity level
  required final pulumi.Input<String> policyRestrictionId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyRestrictionId': policyRestrictionId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyRestrictionId: pulumi.decodeInput(
        map['policyRestrictionId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
