// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkconnectivity_v1_get_policy_based_route_args_doc}
/// Arguments for getPolicyBasedRoute.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_v1_get_policy_based_route_args_doc}
class const GetPolicyBasedRouteArgs({
  required final pulumi.Input<String> policyBasedRouteId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyBasedRouteId': policyBasedRouteId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyBasedRouteId: pulumi.decodeInput(
        map['policyBasedRouteId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
