// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_allocation_rule_details_response.dart';

/// The properties of a cost allocation rule
class const CostAllocationRulePropertiesResponse({
  /// Time at which the rule was created. Rules that change cost for the same resource are applied in order of creation.
  required final pulumi.Input<String> createdDate,

  /// Description of a cost allocation rule.
  final pulumi.Input<String?>? description,

  /// Resource information for the cost allocation rule
  required final pulumi.Input<CostAllocationRuleDetailsResponse> details,

  /// Status of the rule
  required final pulumi.Input<String> status,

  /// Time at which the rule was last updated.
  required final pulumi.Input<String> updatedDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdDate': createdDate,
      'description': ?description,
      'details':
          pulumi.Input.mapInputValue<
            CostAllocationRuleDetailsResponse,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'status': status,
      'updatedDate': updatedDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdDate: pulumi.decodeInput(map['createdDate'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeObjectInput(
        map['details'],
        CostAllocationRuleDetailsResponse.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updatedDate: pulumi.decodeInput(map['updatedDate'], pulumi.decodeString),
    );
  }
}
