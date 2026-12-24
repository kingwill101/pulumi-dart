// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_dhcp_options_filter.dart';

/// Result data returned by getVpcDhcpOptions.
class const GetVpcDhcpOptionsResult({
  /// ARN of the DHCP Options Set.
  final String? arn,
  final String? dhcpOptionsId,

  /// Suffix domain name to used when resolving non Fully Qualified Domain NamesE.g., the `search` value in the `/etc/resolv.conf` file.
  final String? domainName,

  /// List of name servers.
  final List<String>? domainNameServers,
  final List<GetVpcDhcpOptionsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// How frequently, in seconds, a running instance with an IPv6 assigned to it goes through DHCPv6 lease renewal.
  final String? ipv6AddressPreferredLeaseTime,

  /// List of NETBIOS name servers.
  final List<String>? netbiosNameServers,

  /// NetBIOS node type (1, 2, 4, or 8). For more information about these node types, see [RFC 2132](http://www.ietf.org/rfc/rfc2132.txt).
  final String? netbiosNodeType,

  /// List of NTP servers.
  final List<String>? ntpServers,

  /// ID of the AWS account that owns the DHCP options set.
  final String? ownerId,
  final String? region,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dhcpOptionsId': ?dhcpOptionsId,
      'domainName': ?domainName,
      'domainNameServers': ?domainNameServers,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcDhcpOptionsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ipv6AddressPreferredLeaseTime': ?ipv6AddressPreferredLeaseTime,
      'netbiosNameServers': ?netbiosNameServers,
      'netbiosNodeType': ?netbiosNodeType,
      'ntpServers': ?ntpServers,
      'ownerId': ?ownerId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      dhcpOptionsId: pulumi.decodeOptional(
        map['dhcpOptionsId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      domainNameServers: pulumi.decodeOptional(
        map['domainNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcDhcpOptionsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv6AddressPreferredLeaseTime: pulumi.decodeOptional(
        map['ipv6AddressPreferredLeaseTime'],
        pulumi.decodeString,
      ),
      netbiosNameServers: pulumi.decodeOptional(
        map['netbiosNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      netbiosNodeType: pulumi.decodeOptional(
        map['netbiosNodeType'],
        pulumi.decodeString,
      ),
      ntpServers: pulumi.decodeOptional(
        map['ntpServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
