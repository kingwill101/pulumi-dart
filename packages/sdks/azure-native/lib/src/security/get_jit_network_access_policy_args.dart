// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_jit_network_access_policy_args_doc}
/// Arguments for getJitNetworkAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_security_get_jit_network_access_policy_args_doc}
class const GetJitNetworkAccessPolicyArgs({
  /// The location where ASC stores the data of the subscription. can be retrieved from Get locations
  required final pulumi.Input<String> ascLocation,

  /// Name of a Just-in-Time access configuration policy.
  required final pulumi.Input<String> jitNetworkAccessPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ascLocation': ascLocation,
      'jitNetworkAccessPolicyName': jitNetworkAccessPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ascLocation: pulumi.decodeInput(map['ascLocation'], pulumi.decodeString),
      jitNetworkAccessPolicyName: pulumi.decodeInput(
        map['jitNetworkAccessPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
