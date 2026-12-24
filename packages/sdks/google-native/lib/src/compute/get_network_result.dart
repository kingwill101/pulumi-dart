// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_peering_response.dart';
import 'network_routing_config_response.dart';

/// Result data returned by getNetwork.
class const GetNetworkResult({
  /// Must be set to create a VPC network. If not set, a legacy network is created. When set to true, the VPC network is created in auto mode. When set to false, the VPC network is created in custom mode. An auto mode VPC network starts with one subnet per region. Each subnet has a predetermined range as described in Auto mode VPC network IP ranges. For custom mode VPC networks, you can add subnets using the subnetworks insert method.
  final bool? autoCreateSubnetworks,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this field when you create the resource.
  final String? description,

  /// Enable ULA internal ipv6 on this network. Enabling this feature will assign a /48 from google defined ULA prefix fd20::/20. .
  final bool? enableUlaInternalIpv6,

  /// URL of the firewall policy the network is associated with.
  final String? firewallPolicy,

  /// The gateway address for default routing out of the network, selected by Google Cloud.
  final String? gatewayIPv4,

  /// When enabling ula internal ipv6, caller optionally can specify the /48 range they want from the google defined ULA prefix fd20::/20. The input must be a valid /48 ULA IPv6 address and must be within the fd20::/20. Operation will fail if the speficied /48 is already in used by another resource. If the field is not speficied, then a /48 range will be randomly allocated from fd20::/20 and returned via this field. .
  final String? internalIpv6Range,

  /// Deprecated in favor of subnet mode networks. The range of internal addresses that are legal on this network. This range is a CIDR specification, for example: 192.168.0.0/16. Provided by the client when the network is created.
  final String? ipv4Range,

  /// Type of the resource. Always compute#network for networks.
  final String? kind,

  /// Maximum Transmission Unit in bytes. The minimum value for this field is 1300 and the maximum value is 8896. The suggested value is 1500, which is the default MTU used on the Internet, or 8896 if you want to use Jumbo frames. If unspecified, the value defaults to 1460.
  final int? mtu,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?`. The first character must be a lowercase letter, and all following characters (except for the last character) must be a dash, lowercase letter, or digit. The last character must be a lowercase letter or digit.
  final String? name,

  /// The network firewall policy enforcement order. Can be either AFTER_CLASSIC_FIREWALL or BEFORE_CLASSIC_FIREWALL. Defaults to AFTER_CLASSIC_FIREWALL if the field is not specified.
  final String? networkFirewallPolicyEnforcementOrder,

  /// A list of network peerings for the resource.
  final List<NetworkPeeringResponse>? peerings,

  /// URL of the region where the regional network resides. This field is not applicable to global network. You must specify this field as part of the HTTP request URL. It is not settable as a field in the request body.
  final String? region,

  /// The network-level routing configuration for this network. Used by Cloud Router to determine what type of network-wide routing behavior to enforce.
  final NetworkRoutingConfigResponse? routingConfig,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Server-defined fully-qualified URLs for all subnetworks in this VPC network.
  final List<String>? subnetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCreateSubnetworks': ?autoCreateSubnetworks,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'enableUlaInternalIpv6': ?enableUlaInternalIpv6,
      'firewallPolicy': ?firewallPolicy,
      'gatewayIPv4': ?gatewayIPv4,
      'internalIpv6Range': ?internalIpv6Range,
      'ipv4Range': ?ipv4Range,
      'kind': ?kind,
      'mtu': ?mtu,
      'name': ?name,
      'networkFirewallPolicyEnforcementOrder':
          ?networkFirewallPolicyEnforcementOrder,
      'peerings': ?switch (peerings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NetworkPeeringResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
      'routingConfig': ?routingConfig?.toMap(),
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'subnetworks': ?subnetworks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCreateSubnetworks: pulumi.decodeOptional(
        map['autoCreateSubnetworks'],
        pulumi.decodeBool,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enableUlaInternalIpv6: pulumi.decodeOptional(
        map['enableUlaInternalIpv6'],
        pulumi.decodeBool,
      ),
      firewallPolicy: pulumi.decodeOptional(
        map['firewallPolicy'],
        pulumi.decodeString,
      ),
      gatewayIPv4: pulumi.decodeOptional(
        map['gatewayIPv4'],
        pulumi.decodeString,
      ),
      internalIpv6Range: pulumi.decodeOptional(
        map['internalIpv6Range'],
        pulumi.decodeString,
      ),
      ipv4Range: pulumi.decodeOptional(map['ipv4Range'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      mtu: pulumi.decodeOptional(map['mtu'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkFirewallPolicyEnforcementOrder: pulumi.decodeOptional(
        map['networkFirewallPolicyEnforcementOrder'],
        pulumi.decodeString,
      ),
      peerings: pulumi.decodeOptional(
        map['peerings'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkPeeringResponse.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routingConfig: pulumi.decodeNullableObject(
        map['routingConfig'],
        NetworkRoutingConfigResponse.fromMap,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      subnetworks: pulumi.decodeOptional(
        map['subnetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
