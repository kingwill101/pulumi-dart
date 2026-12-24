// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPrincipalPolicySimulationResultMatchedStatement({
  /// Identifier of one of the policies used as input to the simulation.
  required final pulumi.Input<String> sourcePolicyId,

  /// The type of the policy identified in source_policy_id.
  required final pulumi.Input<String> sourcePolicyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourcePolicyId': sourcePolicyId,
      'sourcePolicyType': sourcePolicyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourcePolicyId: pulumi.decodeInput(
        map['sourcePolicyId'],
        pulumi.decodeString,
      ),
      sourcePolicyType: pulumi.decodeInput(
        map['sourcePolicyType'],
        pulumi.decodeString,
      ),
    );
  }
}
