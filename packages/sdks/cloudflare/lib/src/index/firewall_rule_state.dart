// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_rule_action.dart';
import 'firewall_rule_filter.dart';

/// Input properties used for looking up and filtering FirewallRule resources.
class const FirewallRuleState({
  /// The action to perform when the threshold of matched traffic within the configured period is exceeded.
  final pulumi.Input<FirewallRuleAction?>? action,

  /// An informative summary of the firewall rule.
  final pulumi.Input<String?>? description,
  final pulumi.Input<FirewallRuleFilter?>? filter,

  /// When true, indicates that the firewall rule is currently paused.
  final pulumi.Input<bool?>? paused,

  /// The priority of the rule. Optional value used to define the processing order. A lower number indicates a higher priority. If not provided, rules with a defined priority will be processed before rules without a priority.
  final pulumi.Input<double?>? priority,
  final pulumi.Input<List<String>?>? products,

  /// A short reference tag. Allows you to select related firewall rules.
  final pulumi.Input<String?>? ref,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'description': ?description,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallRuleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'paused': ?paused,
      'priority': ?priority,
      'products': ?products,
      'ref': ?ref,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        FirewallRuleAction.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        FirewallRuleFilter.fromMap,
      ),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      products: pulumi.decodeOptionalInput(
        map['products'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
