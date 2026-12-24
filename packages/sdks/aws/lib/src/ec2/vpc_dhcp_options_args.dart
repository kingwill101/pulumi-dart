// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_dhcp_options_vpc_dhcp_options_args_doc}
/// The set of arguments for VpcDhcpOptions.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_dhcp_options_vpc_dhcp_options_args_doc}
class const VpcDhcpOptionsArgs({
  /// the suffix domain name to use by default when resolving non Fully Qualified Domain Names. In other words, this is what ends up being the `search` value in the `/etc/resolv.conf` file.
  final pulumi.Input<String?>? domainName,

  /// List of name servers to configure in `/etc/resolv.conf`. If you want to use the default AWS nameservers you should set this to `AmazonProvidedDNS`.
  final pulumi.Input<List<String>?>? domainNameServers,

  /// How frequently, in seconds, a running instance with an IPv6 assigned to it goes through DHCPv6 lease renewal. Acceptable values are between 140 and 2147483647 (approximately 68 years). If no value is entered, the default lease time is 140 seconds. If you use long-term addressing for EC2 instances, you can increase the lease time and avoid frequent lease renewal requests. Lease renewal typically occurs when half of the lease time has elapsed.
  final pulumi.Input<String?>? ipv6AddressPreferredLeaseTime,

  /// List of NETBIOS name servers.
  final pulumi.Input<List<String>?>? netbiosNameServers,

  /// NetBIOS node type (1, 2, 4, or 8). AWS recommends to specify 2 since broadcast and multicast are not supported in their network. For more information about these node types, see [RFC 2132](http://www.ietf.org/rfc/rfc2132.txt).
  final pulumi.Input<String?>? netbiosNodeType,

  /// List of NTP servers to configure.
  final pulumi.Input<List<String>?>? ntpServers,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// &gt; **Note:** All arguments are optional but at least one must be specified. `domainNameServers`, `netbiosNameServers`, and `ntpServers` are limited to four servers each. To use the DHCP Options Set you must associate it to a VPC using `aws.ec2.VpcDhcpOptionsAssociation`. If you delete a DHCP Options Set, all VPCs using it will be associated to AWS's `default` DHCP Option Set. In most cases, set `domainNameServers` to `AmazonProvidedDNS` unless configuring your own DNS.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'domainNameServers': ?domainNameServers,
      'ipv6AddressPreferredLeaseTime': ?ipv6AddressPreferredLeaseTime,
      'netbiosNameServers': ?netbiosNameServers,
      'netbiosNodeType': ?netbiosNodeType,
      'ntpServers': ?ntpServers,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainNameServers: pulumi.decodeOptionalInput(
        map['domainNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6AddressPreferredLeaseTime: pulumi.decodeOptionalInput(
        map['ipv6AddressPreferredLeaseTime'],
        pulumi.decodeString,
      ),
      netbiosNameServers: pulumi.decodeOptionalInput(
        map['netbiosNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      netbiosNodeType: pulumi.decodeOptionalInput(
        map['netbiosNodeType'],
        pulumi.decodeString,
      ),
      ntpServers: pulumi.decodeOptionalInput(
        map['ntpServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
