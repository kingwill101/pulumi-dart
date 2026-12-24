// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceTemplateNetworkInterfaceIpv6AccessConfig({
  /// The first IPv6 address of the external IPv6 range associated with this instance, prefix length is stored in externalIpv6PrefixLength in ipv6AccessConfig. The field is output only, an IPv6 address from a subnetwork associated with the instance will be allocated dynamically.
  required final pulumi.Input<String> externalIpv6,

  /// The prefix length of the external IPv6 range.
  required final pulumi.Input<String> externalIpv6PrefixLength,

  /// The name of the instance template. One of `name`, `filter` or `selfLinkUnique` must be provided.
  required final pulumi.Input<String> name,

  /// The [networking tier][network-tier] used for configuring
  /// this instance template. This field can take the following values: PREMIUM or
  /// STANDARD. If this field is not specified, it is assumed to be PREMIUM.
  required final pulumi.Input<String> networkTier,

  /// The domain name to be used when creating DNSv6 records for the external IPv6 ranges.
  required final pulumi.Input<String> publicPtrDomainName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIpv6': externalIpv6,
      'externalIpv6PrefixLength': externalIpv6PrefixLength,
      'name': name,
      'networkTier': networkTier,
      'publicPtrDomainName': publicPtrDomainName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIpv6: pulumi.decodeInput(
        map['externalIpv6'],
        pulumi.decodeString,
      ),
      externalIpv6PrefixLength: pulumi.decodeInput(
        map['externalIpv6PrefixLength'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkTier: pulumi.decodeInput(map['networkTier'], pulumi.decodeString),
      publicPtrDomainName: pulumi.decodeInput(
        map['publicPtrDomainName'],
        pulumi.decodeString,
      ),
    );
  }
}
