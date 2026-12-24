// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionInstanceTemplateNetworkInterfaceIpv6AccessConfig({
  /// The first IPv6 address of the external IPv6 range associated with this instance, prefix length is stored in externalIpv6PrefixLength in ipv6AccessConfig. The field is output only, an IPv6 address from a subnetwork associated with the instance will be allocated dynamically.
  final pulumi.Input<String?>? externalIpv6,

  /// The prefix length of the external IPv6 range.
  final pulumi.Input<String?>? externalIpv6PrefixLength,

  /// The name of the instance template. If you leave
  /// this blank, Terraform will auto-generate a unique name.
  final pulumi.Input<String?>? name,

  /// The service-level to be provided for IPv6 traffic when the subnet has an external subnet. Only PREMIUM tier is valid for IPv6
  required final pulumi.Input<String> networkTier,

  /// The domain name to be used when creating DNSv6 records for the external IPv6 ranges.
  final pulumi.Input<String?>? publicPtrDomainName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIpv6': ?externalIpv6,
      'externalIpv6PrefixLength': ?externalIpv6PrefixLength,
      'name': ?name,
      'networkTier': networkTier,
      'publicPtrDomainName': ?publicPtrDomainName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIpv6: pulumi.decodeOptionalInput(
        map['externalIpv6'],
        pulumi.decodeString,
      ),
      externalIpv6PrefixLength: pulumi.decodeOptionalInput(
        map['externalIpv6PrefixLength'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkTier: pulumi.decodeInput(map['networkTier'], pulumi.decodeString),
      publicPtrDomainName: pulumi.decodeOptionalInput(
        map['publicPtrDomainName'],
        pulumi.decodeString,
      ),
    );
  }
}
