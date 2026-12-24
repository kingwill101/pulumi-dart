// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_allocation_rule_details.dart';

/// The properties of a cost allocation rule
class const CostAllocationRuleProperties({
  /// Description of a cost allocation rule.
  final pulumi.Input<String?>? description,

  /// Resource information for the cost allocation rule
  required final pulumi.Input<CostAllocationRuleDetails> details,

  /// Status of the rule
  required final pulumi.Input<dynamic> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'details':
          pulumi.Input.mapInputValue<
            CostAllocationRuleDetails,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeObjectInput(
        map['details'],
        CostAllocationRuleDetails.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], (value) => value),
    );
  }
}
