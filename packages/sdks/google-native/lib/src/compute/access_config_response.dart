// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An access configuration attached to an instance's network interface. Only one access config per instance is supported.
class const AccessConfigResponse({
  /// Applies to ipv6AccessConfigs only. The first IPv6 address of the external IPv6 range associated with this instance, prefix length is stored in externalIpv6PrefixLength in ipv6AccessConfig. To use a static external IP address, it must be unused and in the same region as the instance's zone. If not specified, Google Cloud will automatically assign an external IPv6 address from the instance's subnetwork.
  required final pulumi.Input<String> externalIpv6,

  /// Applies to ipv6AccessConfigs only. The prefix length of the external IPv6 range.
  required final pulumi.Input<int> externalIpv6PrefixLength,

  /// Type of the resource. Always compute#accessConfig for access configs.
  required final pulumi.Input<String> kind,

  /// The name of this access configuration. In accessConfigs (IPv4), the default and recommended name is External NAT, but you can use any arbitrary string, such as My external IP or Network Access. In ipv6AccessConfigs, the recommend name is External IPv6.
  required final pulumi.Input<String> name,

  /// Applies to accessConfigs (IPv4) only. An external IP address associated with this instance. Specify an unused static external IP address available to the project or leave this field undefined to use an IP from a shared ephemeral IP address pool. If you specify a static external IP address, it must live in the same region as the zone of the instance.
  required final pulumi.Input<String> natIP,

  /// This signifies the networking tier used for configuring this access configuration and can only take the following values: PREMIUM, STANDARD. If an AccessConfig is specified without a valid external IP address, an ephemeral IP will be created with this networkTier. If an AccessConfig with a valid external IP address is specified, it must match that of the networkTier associated with the Address resource owning that IP.
  required final pulumi.Input<String> networkTier,

  /// The public DNS domain name for the instance.
  required final pulumi.Input<String> publicDnsName,

  /// The DNS domain name for the public PTR record. You can set this field only if the `setPublicPtr` field is enabled in accessConfig. If this field is unspecified in ipv6AccessConfig, a default PTR record will be createc for first IP in associated external IPv6 range.
  required final pulumi.Input<String> publicPtrDomainName,

  /// The resource URL for the security policy associated with this access config.
  required final pulumi.Input<String> securityPolicy,

  /// Specifies whether a public DNS 'A' record should be created for the external IP address of this access configuration.
  required final pulumi.Input<bool> setPublicDns,

  /// Specifies whether a public DNS 'PTR' record should be created to map the external IP address of the instance to a DNS domain name. This field is not used in ipv6AccessConfig. A default PTR record will be created if the VM has external IPv6 range associated.
  required final pulumi.Input<bool> setPublicPtr,

  /// The type of configuration. In accessConfigs (IPv4), the default and only option is ONE_TO_ONE_NAT. In ipv6AccessConfigs, the default and only option is DIRECT_IPV6.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIpv6': externalIpv6,
      'externalIpv6PrefixLength': externalIpv6PrefixLength,
      'kind': kind,
      'name': name,
      'natIP': natIP,
      'networkTier': networkTier,
      'publicDnsName': publicDnsName,
      'publicPtrDomainName': publicPtrDomainName,
      'securityPolicy': securityPolicy,
      'setPublicDns': setPublicDns,
      'setPublicPtr': setPublicPtr,
      'type': type,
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
        pulumi.decodeInt,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      natIP: pulumi.decodeInput(map['natIP'], pulumi.decodeString),
      networkTier: pulumi.decodeInput(map['networkTier'], pulumi.decodeString),
      publicDnsName: pulumi.decodeInput(
        map['publicDnsName'],
        pulumi.decodeString,
      ),
      publicPtrDomainName: pulumi.decodeInput(
        map['publicPtrDomainName'],
        pulumi.decodeString,
      ),
      securityPolicy: pulumi.decodeInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
      setPublicDns: pulumi.decodeInput(map['setPublicDns'], pulumi.decodeBool),
      setPublicPtr: pulumi.decodeInput(map['setPublicPtr'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
