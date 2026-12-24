// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_firewall_application_rule.dart';
import 'azure_firewall_rcaction.dart';

/// Application rule collection resource.
class const AzureFirewallApplicationRuleCollection({
  /// The action type of a rule collection.
  final pulumi.Input<AzureFirewallRCAction?>? action,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within the Azure firewall. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Priority of the application rule collection resource.
  final pulumi.Input<int?>? priority,

  /// Collection of rules used by a application rule collection.
  final pulumi.Input<List<AzureFirewallApplicationRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFirewallRCAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallApplicationRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallApplicationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        AzureFirewallRCAction.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallApplicationRule.fromMap,
        ),
      ),
    );
  }
}
