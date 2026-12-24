// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicenetworking_get_security_policies_interface_args_doc}
/// Arguments for getSecurityPoliciesInterface.
/// {@endtemplate}
/// {@macro pulumi_servicenetworking_get_security_policies_interface_args_doc}
class const GetSecurityPoliciesInterfaceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SecurityPolicy
  required final pulumi.Input<String> securityPolicyName,

  /// traffic controller name for path
  required final pulumi.Input<String> trafficControllerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'securityPolicyName': securityPolicyName,
      'trafficControllerName': trafficControllerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityPolicyName: pulumi.decodeInput(
        map['securityPolicyName'],
        pulumi.decodeString,
      ),
      trafficControllerName: pulumi.decodeInput(
        map['trafficControllerName'],
        pulumi.decodeString,
      ),
    );
  }
}
