// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subnetwork_secondary_ip_range.dart';

/// Result data returned by getSubnetwork.
class const GetSubnetworkResult({
  /// Description of this subnetwork.
  final String? description,

  /// The external IPv6 address range that is assigned to this subnetwork.
  final String? externalIpv6Prefix,

  /// The IP address of the gateway.
  final String? gatewayAddress,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The internal IPv6 address range that is assigned to this subnetwork.
  final String? internalIpv6Prefix,

  /// The range of IP addresses belonging to this subnetwork
  /// secondary range.
  final String? ipCidrRange,

  /// The access type of IPv6 address this subnet holds. Possible values are: `EXTERNAL`, `INTERNAL`.
  final String? ipv6AccessType,
  final String? name,

  /// The network name or resource link to the parent
  /// network of this subnetwork.
  final String? network,

  /// Whether the VMs in this subnet
  /// can access Google services without assigned external IP
  /// addresses.
  final bool? privateIpGoogleAccess,
  final String? project,
  final String? region,

  /// An array of configurations for secondary IP ranges for
  /// VM instances contained in this subnetwork. Structure is documented below.
  final List<GetSubnetworkSecondaryIpRange>? secondaryIpRanges,
  final String? selfLink,

  /// The stack type for the subnet. Possible values are: `IPV4_ONLY`, `IPV4_IPV6`, `IPV6_ONLY`.
  final String? stackType,

  /// The numeric ID of the resource.
  final int? subnetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'externalIpv6Prefix': ?externalIpv6Prefix,
      'gatewayAddress': ?gatewayAddress,
      'id': ?id,
      'internalIpv6Prefix': ?internalIpv6Prefix,
      'ipCidrRange': ?ipCidrRange,
      'ipv6AccessType': ?ipv6AccessType,
      'name': ?name,
      'network': ?network,
      'privateIpGoogleAccess': ?privateIpGoogleAccess,
      'project': ?project,
      'region': ?region,
      'secondaryIpRanges': ?switch (secondaryIpRanges) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubnetworkSecondaryIpRange,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'stackType': ?stackType,
      'subnetworkId': ?subnetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      externalIpv6Prefix: pulumi.decodeOptional(
        map['externalIpv6Prefix'],
        pulumi.decodeString,
      ),
      gatewayAddress: pulumi.decodeOptional(
        map['gatewayAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internalIpv6Prefix: pulumi.decodeOptional(
        map['internalIpv6Prefix'],
        pulumi.decodeString,
      ),
      ipCidrRange: pulumi.decodeOptional(
        map['ipCidrRange'],
        pulumi.decodeString,
      ),
      ipv6AccessType: pulumi.decodeOptional(
        map['ipv6AccessType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      privateIpGoogleAccess: pulumi.decodeOptional(
        map['privateIpGoogleAccess'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      secondaryIpRanges: pulumi.decodeOptional(
        map['secondaryIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubnetworkSecondaryIpRange.fromMap,
        ),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      stackType: pulumi.decodeOptional(map['stackType'], pulumi.decodeString),
      subnetworkId: pulumi.decodeOptional(
        map['subnetworkId'],
        pulumi.decodeInt,
      ),
    );
  }
}
