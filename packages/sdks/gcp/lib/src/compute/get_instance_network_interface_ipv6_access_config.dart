// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceNetworkInterfaceIpv6AccessConfig({
  /// The first IPv6 address of the external IPv6 range associated with this instance, prefix length is stored in externalIpv6PrefixLength in ipv6AccessConfig. To use a static external IP address, it must be unused and in the same region as the instance's zone. If not specified, Google Cloud will automatically assign an external IPv6 address from the instance's subnetwork.
  required final pulumi.Input<String> externalIpv6,

  /// The prefix length of the external IPv6 range.
  required final pulumi.Input<String> externalIpv6PrefixLength,

  /// The name of the instance. One of `name` or `selfLink` must be provided.
  required final pulumi.Input<String> name,

  /// The [networking tier][network-tier] used for configuring this instance. One of `PREMIUM` or `STANDARD`.
  required final pulumi.Input<String> networkTier,

  /// The DNS domain name for the public PTR record.
  required final pulumi.Input<String> publicPtrDomainName,

  /// A full or partial URL to a security policy to add to this instance. If this field is set to an empty string it will remove the associated security policy.
  required final pulumi.Input<String> securityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIpv6': externalIpv6,
      'externalIpv6PrefixLength': externalIpv6PrefixLength,
      'name': name,
      'networkTier': networkTier,
      'publicPtrDomainName': publicPtrDomainName,
      'securityPolicy': securityPolicy,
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
      securityPolicy: pulumi.decodeInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
