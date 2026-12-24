// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_ddos_protection_plan_args_doc}
/// Arguments for getDdosProtectionPlan.
/// {@endtemplate}
/// {@macro pulumi_network_get_ddos_protection_plan_args_doc}
class const GetDdosProtectionPlanArgs({
  /// The name of the DDoS protection plan.
  required final pulumi.Input<String> ddosProtectionPlanName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosProtectionPlanName': ddosProtectionPlanName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosProtectionPlanName: pulumi.decodeInput(
        map['ddosProtectionPlanName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
