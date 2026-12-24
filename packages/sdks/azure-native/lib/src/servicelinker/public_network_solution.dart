// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_rules.dart';

/// Indicates public network solution, include firewall rules
class const PublicNetworkSolution({
  /// Optional. Indicates public network solution. If enable, enable public network access of target service with best try. Default is enable. If optOut, opt out public network access configuration.
  final pulumi.Input<dynamic>? action,

  /// Indicates whether to clean up previous operation(such as firewall rules) when Linker is updating or deleting
  final pulumi.Input<dynamic>? deleteOrUpdateBehavior,

  /// Describe firewall rules of target service to make sure source application could connect to the target.
  final pulumi.Input<FirewallRules?>? firewallRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'deleteOrUpdateBehavior': ?deleteOrUpdateBehavior,
      'firewallRules':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallRules,
            Map<String, dynamic>
          >(firewallRules, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      deleteOrUpdateBehavior: pulumi.decodeOptionalInput(
        map['deleteOrUpdateBehavior'],
        (value) => value,
      ),
      firewallRules: pulumi.decodeOptionalObjectInput(
        map['firewallRules'],
        FirewallRules.fromMap,
      ),
    );
  }
}
