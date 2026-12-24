// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_inventory_policy_rule.dart';

/// The storage account blob inventory policy rules.
class const BlobInventoryPolicySchema({
  /// Policy is enabled if set to true.
  required final pulumi.Input<bool> enabled,

  /// The storage account blob inventory policy rules. The rule is applied when it is enabled.
  required final pulumi.Input<List<BlobInventoryPolicyRule>> rules,

  /// The valid value is Inventory
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'rules':
          pulumi.Input.mapInputValue<
            List<BlobInventoryPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  BlobInventoryPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, BlobInventoryPolicyRule.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
