// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkconnectivity_v1_get_policy_based_route_iam_policy_args_doc}
/// Arguments for getPolicyBasedRouteIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_v1_get_policy_based_route_iam_policy_args_doc}
class const GetPolicyBasedRouteIamPolicyArgs({
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  required final pulumi.Input<String> policyBasedRouteId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'policyBasedRouteId': policyBasedRouteId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      policyBasedRouteId: pulumi.decodeInput(
        map['policyBasedRouteId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
