// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_prefix_item_response.dart';
import 'configuration_grouplist_active_security_admin_rules_response.dart';
import 'network_manager_security_group_item_response.dart';

/// Network default admin rule.
class const ActiveDefaultSecurityAdminRulelistActiveSecurityAdminRulesResponse({
  /// Indicates the access allowed for this particular rule
  required final pulumi.Input<String> access,

  /// Deployment time string.
  final pulumi.Input<String?>? commitTime,

  /// A description of the security admin configuration.
  final pulumi.Input<String?>? configurationDescription,

  /// A description for this rule. Restricted to 140 chars.
  required final pulumi.Input<String> description,

  /// The destination port ranges.
  required final pulumi.Input<List<String>> destinationPortRanges,

  /// The destination address prefixes. CIDR or destination IP ranges.
  required final pulumi.Input<List<AddressPrefixItemResponse>> destinations,

  /// Indicates if the traffic matched against the rule in inbound or outbound.
  required final pulumi.Input<String> direction,

  /// Default rule flag.
  final pulumi.Input<String?>? flag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Whether the rule is custom or default.
  /// Expected value is 'Default'.
  required final pulumi.Input<String> kind,

  /// The priority of the rule. The value can be between 1 and 4096. The priority number must be unique for each rule in the collection. The lower the priority number, the higher the priority of the rule.
  required final pulumi.Input<int> priority,

  /// Network protocol this rule applies to.
  required final pulumi.Input<String> protocol,

  /// The provisioning state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// Deployment region.
  final pulumi.Input<String?>? region,

  /// Unique identifier for this resource.
  required final pulumi.Input<String> resourceGuid,

  /// Groups for rule collection
  final pulumi.Input<List<NetworkManagerSecurityGroupItemResponse>?>?
  ruleCollectionAppliesToGroups,

  /// A description of the rule collection.
  final pulumi.Input<String?>? ruleCollectionDescription,

  /// Effective configuration groups.
  final pulumi.Input<
    List<ConfigurationGrouplistActiveSecurityAdminRulesResponse>?
  >?
  ruleGroups,

  /// The source port ranges.
  required final pulumi.Input<List<String>> sourcePortRanges,

  /// The CIDR or source IP ranges.
  required final pulumi.Input<List<AddressPrefixItemResponse>> sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'commitTime': ?commitTime,
      'configurationDescription': ?configurationDescription,
      'description': description,
      'destinationPortRanges': destinationPortRanges,
      'destinations':
          pulumi.Input.mapInputValue<
            List<AddressPrefixItemResponse>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  AddressPrefixItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'direction': direction,
      'flag': ?flag,
      'id': ?id,
      'kind': kind,
      'priority': priority,
      'protocol': protocol,
      'provisioningState': provisioningState,
      'region': ?region,
      'resourceGuid': resourceGuid,
      'ruleCollectionAppliesToGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkManagerSecurityGroupItemResponse>,
            List<Map<String, dynamic>>
          >(
            ruleCollectionAppliesToGroups,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagerSecurityGroupItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleCollectionDescription': ?ruleCollectionDescription,
      'ruleGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationGrouplistActiveSecurityAdminRulesResponse>,
            List<Map<String, dynamic>>
          >(
            ruleGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationGrouplistActiveSecurityAdminRulesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourcePortRanges': sourcePortRanges,
      'sources':
          pulumi.Input.mapInputValue<
            List<AddressPrefixItemResponse>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  AddressPrefixItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      commitTime: pulumi.decodeOptionalInput(
        map['commitTime'],
        pulumi.decodeString,
      ),
      configurationDescription: pulumi.decodeOptionalInput(
        map['configurationDescription'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      destinationPortRanges: pulumi.decodeInput(
        map['destinationPortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) =>
            pulumi.decodeObjectList(value, AddressPrefixItemResponse.fromMap),
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      flag: pulumi.decodeOptionalInput(map['flag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      ruleCollectionAppliesToGroups: pulumi.decodeOptionalInput(
        map['ruleCollectionAppliesToGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagerSecurityGroupItemResponse.fromMap,
        ),
      ),
      ruleCollectionDescription: pulumi.decodeOptionalInput(
        map['ruleCollectionDescription'],
        pulumi.decodeString,
      ),
      ruleGroups: pulumi.decodeOptionalInput(
        map['ruleGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationGrouplistActiveSecurityAdminRulesResponse.fromMap,
        ),
      ),
      sourcePortRanges: pulumi.decodeInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, AddressPrefixItemResponse.fromMap),
      ),
    );
  }
}
