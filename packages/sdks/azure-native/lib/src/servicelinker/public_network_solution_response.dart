// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_rules_response.dart';

/// Indicates public network solution, include firewall rules
class const PublicNetworkSolutionResponse({
  /// Optional. Indicates public network solution. If enable, enable public network access of target service with best try. Default is enable. If optOut, opt out public network access configuration.
  final pulumi.Input<String?>? action,

  /// Indicates whether to clean up previous operation(such as firewall rules) when Linker is updating or deleting
  final pulumi.Input<String?>? deleteOrUpdateBehavior,

  /// Describe firewall rules of target service to make sure source application could connect to the target.
  final pulumi.Input<FirewallRulesResponse?>? firewallRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'deleteOrUpdateBehavior': ?deleteOrUpdateBehavior,
      'firewallRules':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallRulesResponse,
            Map<String, dynamic>
          >(firewallRules, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      deleteOrUpdateBehavior: pulumi.decodeOptionalInput(
        map['deleteOrUpdateBehavior'],
        pulumi.decodeString,
      ),
      firewallRules: pulumi.decodeOptionalObjectInput(
        map['firewallRules'],
        FirewallRulesResponse.fromMap,
      ),
    );
  }
}
