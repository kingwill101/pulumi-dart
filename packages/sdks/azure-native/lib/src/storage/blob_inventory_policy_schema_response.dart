// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_inventory_policy_rule_response.dart';

/// The storage account blob inventory policy rules.
class const BlobInventoryPolicySchemaResponse({
  /// Deprecated Property from API version 2021-04-01 onwards, the required destination container name must be specified at the rule level 'policy.rule.destination'
  required final pulumi.Input<String> destination,

  /// Policy is enabled if set to true.
  required final pulumi.Input<bool> enabled,

  /// The storage account blob inventory policy rules. The rule is applied when it is enabled.
  required final pulumi.Input<List<BlobInventoryPolicyRuleResponse>> rules,

  /// The valid value is Inventory
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'enabled': enabled,
      'rules':
          pulumi.Input.mapInputValue<
            List<BlobInventoryPolicyRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  BlobInventoryPolicyRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          BlobInventoryPolicyRuleResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
