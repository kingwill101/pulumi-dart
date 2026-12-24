// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_allocation_rule_properties.dart';

/// {@template pulumi_costmanagement_cost_allocation_rule_args_doc}
/// The set of arguments for CostAllocationRule.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_cost_allocation_rule_args_doc}
class const CostAllocationRuleArgs({
  /// BillingAccount ID
  required final pulumi.Input<String> billingAccountId,

  /// Cost allocation rule properties
  final pulumi.Input<CostAllocationRuleProperties?>? properties,

  /// Cost allocation rule name. The name cannot include spaces or any non alphanumeric characters other than '_' and '-'. The max length is 260 characters.
  final pulumi.Input<String?>? ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CostAllocationRuleProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'ruleName': ?ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CostAllocationRuleProperties.fromMap,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
    );
  }
}
