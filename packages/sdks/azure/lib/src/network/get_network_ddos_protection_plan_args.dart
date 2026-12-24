// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_ddos_protection_plan_get_network_ddos_protection_plan_args_doc}
/// Arguments for getNetworkDdosProtectionPlan.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_ddos_protection_plan_get_network_ddos_protection_plan_args_doc}
class const GetNetworkDdosProtectionPlanArgs({
  /// The name of the Network DDoS Protection Plan.
  required final pulumi.Input<String> name,

  /// The name of the resource group where the Network DDoS Protection Plan exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
