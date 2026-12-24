// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_rules_result_filter.dart';

class const GetFirewallRulesResult({
  /// The action to apply to a matched request. The `log` action is only available on an Enterprise plan.
  /// Available values: "block", "challenge", "js*challenge", "managed*challenge", "allow", "log", "bypass".
  required final pulumi.Input<String> action,

  /// An informative summary of the firewall rule.
  required final pulumi.Input<String> description,
  required final pulumi.Input<GetFirewallRulesResultFilter> filter,

  /// The unique identifier of the firewall rule.
  required final pulumi.Input<String> id,

  /// When true, indicates that the firewall rule is currently paused.
  required final pulumi.Input<bool> paused,

  /// The priority of the rule. Optional value used to define the processing order. A lower number indicates a higher priority. If not provided, rules with a defined priority will be processed before rules without a priority.
  required final pulumi.Input<double> priority,
  required final pulumi.Input<List<String>> products,

  /// A short reference tag. Allows you to select related firewall rules.
  required final pulumi.Input<String> ref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': description,
      'filter':
          pulumi.Input.mapInputValue<
            GetFirewallRulesResultFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': id,
      'paused': paused,
      'priority': priority,
      'products': products,
      'ref': ref,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        GetFirewallRulesResultFilter.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      paused: pulumi.decodeInput(map['paused'], pulumi.decodeBool),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeNumber),
      products: pulumi.decodeInput(
        map['products'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ref: pulumi.decodeInput(map['ref'], pulumi.decodeString),
    );
  }
}
