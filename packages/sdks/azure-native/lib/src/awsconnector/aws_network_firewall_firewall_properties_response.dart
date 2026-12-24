// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_mapping_network_firewall_firewall_response.dart';
import 'tag_response.dart';

/// Definition of awsNetworkFirewallFirewall
class const AwsNetworkFirewallFirewallPropertiesResponse({
  /// Property deleteProtection
  final pulumi.Input<bool?>? deleteProtection,

  /// Property description
  final pulumi.Input<String?>? description,

  /// Property endpointIds
  final pulumi.Input<List<String>?>? endpointIds,

  /// A resource ARN.
  final pulumi.Input<String?>? firewallArn,

  /// Property firewallId
  final pulumi.Input<String?>? firewallId,

  /// Property firewallName
  final pulumi.Input<String?>? firewallName,

  /// A resource ARN.
  final pulumi.Input<String?>? firewallPolicyArn,

  /// Property firewallPolicyChangeProtection
  final pulumi.Input<bool?>? firewallPolicyChangeProtection,

  /// Property subnetChangeProtection
  final pulumi.Input<bool?>? subnetChangeProtection,

  /// Property subnetMappings
  final pulumi.Input<List<SubnetMappingNetworkFirewallFirewallResponse>?>?
  subnetMappings,

  /// Property tags
  final pulumi.Input<List<TagResponse>?>? tags,

  /// Property vpcId
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': ?deleteProtection,
      'description': ?description,
      'endpointIds': ?endpointIds,
      'firewallArn': ?firewallArn,
      'firewallId': ?firewallId,
      'firewallName': ?firewallName,
      'firewallPolicyArn': ?firewallPolicyArn,
      'firewallPolicyChangeProtection': ?firewallPolicyChangeProtection,
      'subnetChangeProtection': ?subnetChangeProtection,
      'subnetMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubnetMappingNetworkFirewallFirewallResponse>,
            List<Map<String, dynamic>>
          >(
            subnetMappings,
            (value) =>
                pulumi.Input.encodeList<
                  SubnetMappingNetworkFirewallFirewallResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointIds: pulumi.decodeOptionalInput(
        map['endpointIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      firewallArn: pulumi.decodeOptionalInput(
        map['firewallArn'],
        pulumi.decodeString,
      ),
      firewallId: pulumi.decodeOptionalInput(
        map['firewallId'],
        pulumi.decodeString,
      ),
      firewallName: pulumi.decodeOptionalInput(
        map['firewallName'],
        pulumi.decodeString,
      ),
      firewallPolicyArn: pulumi.decodeOptionalInput(
        map['firewallPolicyArn'],
        pulumi.decodeString,
      ),
      firewallPolicyChangeProtection: pulumi.decodeOptionalInput(
        map['firewallPolicyChangeProtection'],
        pulumi.decodeBool,
      ),
      subnetChangeProtection: pulumi.decodeOptionalInput(
        map['subnetChangeProtection'],
        pulumi.decodeBool,
      ),
      subnetMappings: pulumi.decodeOptionalInput(
        map['subnetMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          SubnetMappingNetworkFirewallFirewallResponse.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
