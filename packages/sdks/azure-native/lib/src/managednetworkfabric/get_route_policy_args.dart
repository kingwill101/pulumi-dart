// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_route_policy_args_doc}
/// Arguments for getRoutePolicy.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_route_policy_args_doc}
class const GetRoutePolicyArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Route Policy.
  required final pulumi.Input<String> routePolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'routePolicyName': routePolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routePolicyName: pulumi.decodeInput(
        map['routePolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
