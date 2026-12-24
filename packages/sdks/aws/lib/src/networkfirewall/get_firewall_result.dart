// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_availability_zone_mapping.dart';
import 'get_firewall_encryption_configuration.dart';
import 'get_firewall_firewall_status.dart';
import 'get_firewall_igw_firewall_configuration.dart';
import 'get_firewall_subnet_mapping.dart';

/// Result data returned by getFirewall.
class const GetFirewallResult({
  final String? arn,

  /// Whether the firewall is protected against changes to its Availability Zone configuration.
  final bool? availabilityZoneChangeProtection,

  /// Set of Availability Zones where the firewall endpoints are created for a transit gateway-attached firewall.
  final List<GetFirewallAvailabilityZoneMapping>? availabilityZoneMappings,

  /// Whether the firewall is protected against deletion.
  final bool? deleteProtection,

  /// Description of the firewall.
  final String? description,

  /// Set of types for which to collect analysis metrics.
  final List<String>? enabledAnalysisTypes,

  /// KMS encryption settings for the firewall.
  final List<GetFirewallEncryptionConfiguration>? encryptionConfigurations,

  /// ARN of the VPC Firewall policy.
  final String? firewallPolicyArn,

  /// Whether the firewall is protected against a change to the firewall policy association.
  final bool? firewallPolicyChangeProtection,

  /// Nested list of information about the current status of the firewall.
  final List<GetFirewallFirewallStatus>? firewallStatuses,
  final String? firewallType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Internet gateway firewall settings. Only set for internet gateway firewalls.
  final List<GetFirewallIgwFirewallConfiguration>? igwFirewallConfigurations,
  final String? name,
  final String? region,

  /// Whether the firewall is protected against changes to the subnet associations.
  final bool? subnetChangeProtection,

  /// Set of configuration blocks describing the public subnets. Each subnet must belong to a different Availability Zone in the VPC. AWS Network Firewall creates a firewall endpoint in each subnet.
  final List<GetFirewallSubnetMapping>? subnetMappings,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final Map<String, String>? tags,

  /// Unique identifier of the transit gateway associated with this firewall.
  final String? transitGatewayId,

  /// AWS account ID that owns the transit gateway.
  final String? transitGatewayOwnerAccountId,

  /// String token used when updating a firewall.
  final String? updateToken,

  /// Unique identifier of the VPC where AWS Network Firewall should create the firewall.
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZoneChangeProtection': ?availabilityZoneChangeProtection,
      'availabilityZoneMappings': ?switch (availabilityZoneMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallAvailabilityZoneMapping,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deleteProtection': ?deleteProtection,
      'description': ?description,
      'enabledAnalysisTypes': ?enabledAnalysisTypes,
      'encryptionConfigurations': ?switch (encryptionConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallEncryptionConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'firewallPolicyArn': ?firewallPolicyArn,
      'firewallPolicyChangeProtection': ?firewallPolicyChangeProtection,
      'firewallStatuses': ?switch (firewallStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallFirewallStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'firewallType': ?firewallType,
      'id': ?id,
      'igwFirewallConfigurations': ?switch (igwFirewallConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallIgwFirewallConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'region': ?region,
      'subnetChangeProtection': ?subnetChangeProtection,
      'subnetMappings': ?switch (subnetMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallSubnetMapping,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'transitGatewayId': ?transitGatewayId,
      'transitGatewayOwnerAccountId': ?transitGatewayOwnerAccountId,
      'updateToken': ?updateToken,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZoneChangeProtection: pulumi.decodeOptional(
        map['availabilityZoneChangeProtection'],
        pulumi.decodeBool,
      ),
      availabilityZoneMappings: pulumi.decodeOptional(
        map['availabilityZoneMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallAvailabilityZoneMapping.fromMap,
        ),
      ),
      deleteProtection: pulumi.decodeOptional(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabledAnalysisTypes: pulumi.decodeOptional(
        map['enabledAnalysisTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      encryptionConfigurations: pulumi.decodeOptional(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallEncryptionConfiguration.fromMap,
        ),
      ),
      firewallPolicyArn: pulumi.decodeOptional(
        map['firewallPolicyArn'],
        pulumi.decodeString,
      ),
      firewallPolicyChangeProtection: pulumi.decodeOptional(
        map['firewallPolicyChangeProtection'],
        pulumi.decodeBool,
      ),
      firewallStatuses: pulumi.decodeOptional(
        map['firewallStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallFirewallStatus.fromMap),
      ),
      firewallType: pulumi.decodeOptional(
        map['firewallType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      igwFirewallConfigurations: pulumi.decodeOptional(
        map['igwFirewallConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallIgwFirewallConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      subnetChangeProtection: pulumi.decodeOptional(
        map['subnetChangeProtection'],
        pulumi.decodeBool,
      ),
      subnetMappings: pulumi.decodeOptional(
        map['subnetMappings'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallSubnetMapping.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      transitGatewayOwnerAccountId: pulumi.decodeOptional(
        map['transitGatewayOwnerAccountId'],
        pulumi.decodeString,
      ),
      updateToken: pulumi.decodeOptional(
        map['updateToken'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
