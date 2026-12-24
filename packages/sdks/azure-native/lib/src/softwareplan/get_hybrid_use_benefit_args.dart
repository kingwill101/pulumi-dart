// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_softwareplan_get_hybrid_use_benefit_args_doc}
/// Arguments for getHybridUseBenefit.
/// {@endtemplate}
/// {@macro pulumi_softwareplan_get_hybrid_use_benefit_args_doc}
class const GetHybridUseBenefitArgs({
  /// This is a unique identifier for a plan. Should be a guid.
  required final pulumi.Input<String> planId,

  /// The scope at which the operation is performed. This is limited to Microsoft.Compute/virtualMachines and Microsoft.Compute/hostGroups/hosts for now
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'planId': planId, 'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
