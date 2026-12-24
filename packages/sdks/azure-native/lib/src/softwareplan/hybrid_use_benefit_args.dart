// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';

/// {@template pulumi_softwareplan_hybrid_use_benefit_args_doc}
/// The set of arguments for HybridUseBenefit.
/// {@endtemplate}
/// {@macro pulumi_softwareplan_hybrid_use_benefit_args_doc}
class const HybridUseBenefitArgs({
  /// This is a unique identifier for a plan. Should be a guid.
  final pulumi.Input<String?>? planId,

  /// The scope at which the operation is performed. This is limited to Microsoft.Compute/virtualMachines and Microsoft.Compute/hostGroups/hosts for now
  required final pulumi.Input<String> scope,

  /// Hybrid use benefit SKU
  required final pulumi.Input<Sku> sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'planId': ?planId,
      'scope': scope,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      planId: pulumi.decodeOptionalInput(map['planId'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
    );
  }
}
