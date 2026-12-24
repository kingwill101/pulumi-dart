// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_ddos_custom_policy_args_doc}
/// Arguments for getDdosCustomPolicy.
/// {@endtemplate}
/// {@macro pulumi_network_get_ddos_custom_policy_args_doc}
class const GetDdosCustomPolicyArgs({
  /// The name of the DDoS custom policy.
  required final pulumi.Input<String> ddosCustomPolicyName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosCustomPolicyName': ddosCustomPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosCustomPolicyName: pulumi.decodeInput(
        map['ddosCustomPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
