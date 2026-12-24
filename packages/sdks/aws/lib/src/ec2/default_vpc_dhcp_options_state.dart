// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DefaultVpcDhcpOptions resources.
class const DefaultVpcDhcpOptionsState({
  /// The ARN of the DHCP Options Set.
  final pulumi.Input<String?>? arn,
  final pulumi.Input<String?>? domainName,
  final pulumi.Input<String?>? domainNameServers,
  final pulumi.Input<String?>? ipv6AddressPreferredLeaseTime,

  /// List of NETBIOS name servers.
  final pulumi.Input<String?>? netbiosNameServers,

  /// The NetBIOS node type (1, 2, 4, or 8). AWS recommends to specify 2 since broadcast and multicast are not supported in their network. For more information about these node types, see [RFC 2132](http://www.ietf.org/rfc/rfc2132.txt).
  final pulumi.Input<String?>? netbiosNodeType,
  final pulumi.Input<String?>? ntpServers,

  /// The ID of the AWS account that owns the DHCP options set.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the [provider configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domainName': ?domainName,
      'domainNameServers': ?domainNameServers,
      'ipv6AddressPreferredLeaseTime': ?ipv6AddressPreferredLeaseTime,
      'netbiosNameServers': ?netbiosNameServers,
      'netbiosNodeType': ?netbiosNodeType,
      'ntpServers': ?ntpServers,
      'ownerId': ?ownerId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainNameServers: pulumi.decodeOptionalInput(
        map['domainNameServers'],
        pulumi.decodeString,
      ),
      ipv6AddressPreferredLeaseTime: pulumi.decodeOptionalInput(
        map['ipv6AddressPreferredLeaseTime'],
        pulumi.decodeString,
      ),
      netbiosNameServers: pulumi.decodeOptionalInput(
        map['netbiosNameServers'],
        pulumi.decodeString,
      ),
      netbiosNodeType: pulumi.decodeOptionalInput(
        map['netbiosNodeType'],
        pulumi.decodeString,
      ),
      ntpServers: pulumi.decodeOptionalInput(
        map['ntpServers'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
