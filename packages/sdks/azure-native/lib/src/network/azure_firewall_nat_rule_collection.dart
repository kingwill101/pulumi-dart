// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_firewall_nat_rcaction.dart';
import 'azure_firewall_nat_rule.dart';

/// NAT rule collection resource.
class const AzureFirewallNatRuleCollection({
  /// The action type of a NAT rule collection.
  final pulumi.Input<AzureFirewallNatRCAction?>? action,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within the Azure firewall. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Priority of the NAT rule collection resource.
  final pulumi.Input<int?>? priority,

  /// Collection of rules used by a NAT rule collection.
  final pulumi.Input<List<AzureFirewallNatRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFirewallNatRCAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallNatRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallNatRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        AzureFirewallNatRCAction.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, AzureFirewallNatRule.fromMap),
      ),
    );
  }
}
