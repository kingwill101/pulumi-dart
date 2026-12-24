// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_admin_rule_destination.dart';
import 'network_manager_admin_rule_source.dart';

/// {@template pulumi_network_network_manager_admin_rule_network_manager_admin_rule_args_doc}
/// The set of arguments for NetworkManagerAdminRule.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_admin_rule_network_manager_admin_rule_args_doc}
class const NetworkManagerAdminRuleArgs({
  /// Specifies the action allowed for this Network Manager Admin Rule. Possible values are `Allow`, `AlwaysAllow`, and `Deny`.
  required final pulumi.Input<String> action,

  /// Specifies the ID of the Network Manager Admin Rule Collection. Changing this forces a new Network Manager Admin Rule to be created.
  required final pulumi.Input<String> adminRuleCollectionId,

  /// A description of the Network Manager Admin Rule.
  final pulumi.Input<String?>? description,

  /// A list of string specifies the destination port ranges. Specify one or more single port number or port ranges such as `1024-65535`. Use `*` to specify any port.
  final pulumi.Input<List<String>?>? destinationPortRanges,

  /// One or more `destination` blocks as defined below.
  final pulumi.Input<List<NetworkManagerAdminRuleDestination>?>? destinations,

  /// Indicates if the traffic matched against the rule in inbound or outbound. Possible values are `Inbound` and `Outbound`.
  required final pulumi.Input<String> direction,

  /// Specifies the name which should be used for this Network Manager Admin Rule. Changing this forces a new Network Manager Admin Rule to be created.
  final pulumi.Input<String?>? name,

  /// The priority of the rule. Possible values are integers between `1` and `4096`. The priority number must be unique for each rule in the collection. The lower the priority number, the higher the priority of the rule.
  required final pulumi.Input<int> priority,

  /// Specifies which network protocol this Network Manager Admin Rule applies to. Possible values are `Ah`, `Any`, `Esp`, `Icmp`, `Tcp`, and `Udp`.
  required final pulumi.Input<String> protocol,

  /// A list of string specifies the source port ranges. Specify one or more single port number or port ranges such as `1024-65535`. Use `*` to specify any port.
  final pulumi.Input<List<String>?>? sourcePortRanges,

  /// One or more `source` blocks as defined below.
  final pulumi.Input<List<NetworkManagerAdminRuleSource>?>? sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'adminRuleCollectionId': adminRuleCollectionId,
      'description': ?description,
      'destinationPortRanges': ?destinationPortRanges,
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkManagerAdminRuleDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagerAdminRuleDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'direction': direction,
      'name': ?name,
      'priority': priority,
      'protocol': protocol,
      'sourcePortRanges': ?sourcePortRanges,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkManagerAdminRuleSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagerAdminRuleSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      adminRuleCollectionId: pulumi.decodeInput(
        map['adminRuleCollectionId'],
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
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagerAdminRuleDestination.fromMap,
        ),
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sourcePortRanges: pulumi.decodeOptionalInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagerAdminRuleSource.fromMap,
        ),
      ),
    );
  }
}
