// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_prefix_item.dart';

/// {@template pulumi_network_user_rule_args_doc}
/// The set of arguments for UserRule.
/// {@endtemplate}
/// {@macro pulumi_network_user_rule_args_doc}
class const UserRuleArgs({
  /// The name of the network manager Security Configuration.
  required final pulumi.Input<String> configurationName,

  /// A description for this rule.
  final pulumi.Input<String?>? description,

  /// The destination port ranges.
  final pulumi.Input<List<String>?>? destinationPortRanges,

  /// The destination address prefixes. CIDR or destination IP ranges.
  final pulumi.Input<List<AddressPrefixItem>?>? destinations,

  /// Indicates if the traffic matched against the rule in inbound or outbound.
  required final pulumi.Input<dynamic> direction,

  /// Whether the rule is custom or default.
  /// Expected value is 'Custom'.
  required final pulumi.Input<String> kind,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// Network protocol this rule applies to.
  required final pulumi.Input<dynamic> protocol,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the network manager security Configuration rule collection.
  required final pulumi.Input<String> ruleCollectionName,

  /// The name of the rule.
  final pulumi.Input<String?>? ruleName,

  /// The source port ranges.
  final pulumi.Input<List<String>?>? sourcePortRanges,

  /// The CIDR or source IP ranges.
  final pulumi.Input<List<AddressPrefixItem>?>? sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'description': ?description,
      'destinationPortRanges': ?destinationPortRanges,
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AddressPrefixItem>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  AddressPrefixItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'direction': direction,
      'kind': kind,
      'networkManagerName': networkManagerName,
      'protocol': protocol,
      'resourceGroupName': resourceGroupName,
      'ruleCollectionName': ruleCollectionName,
      'ruleName': ?ruleName,
      'sourcePortRanges': ?sourcePortRanges,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AddressPrefixItem>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  AddressPrefixItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationPortRanges: pulumi.decodeOptionalInput(
        map['destinationPortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(value, AddressPrefixItem.fromMap),
      ),
      direction: pulumi.decodeInput(map['direction'], (value) => value),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollectionName: pulumi.decodeInput(
        map['ruleCollectionName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      sourcePortRanges: pulumi.decodeOptionalInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, AddressPrefixItem.fromMap),
      ),
    );
  }
}
