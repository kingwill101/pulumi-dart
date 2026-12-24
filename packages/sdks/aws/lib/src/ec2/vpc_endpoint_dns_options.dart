// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcEndpointDnsOptions({
  /// DNS records created for the endpoint. Valid values are `ipv4`, `dualstack`, `service-defined`, and `ipv6`.
  final pulumi.Input<String?>? dnsRecordIpType,

  /// Whether to enable private DNS only for inbound endpoints. This option is available only for interface endpoints of services that support both gateway and interface endpoints. A gateway endpoint for the same service must be created before an interface endpoint is created. Traffic originating from the VPC is routed to the gateway endpoint, while traffic originating from on-premises is routed to the interface endpoint. Defaults to `false`. This argument can be specified only if `privateDnsEnabled` is `true`.
  final pulumi.Input<bool?>? privateDnsOnlyForInboundResolverEndpoint,

  /// Preference for which private domains have a private hosted zone created for and associated with the specified VPC. Valid values are `ALL_DOMAINS`, `VERIFIED_DOMAINS_ONLY`, `VERIFIED_DOMAINS_AND_SPECIFIED_DOMAINS`, and `SPECIFIED_DOMAINS_ONLY`. Only supported when `privateDnsEnabled` is `true` and when the `vpcEndpointType` is `ServiceNetwork` or `Resource`.
  final pulumi.Input<String?>? privateDnsPreference,

  /// List of private domains to create private hosted zones for and associate with the specified VPC. Must be specified when `privateDnsEnabled` is `true` and `privateDnsPreference` is set to either `VERIFIED_DOMAINS_AND_SPECIFIED_DOMAINS` or `SPECIFIED_DOMAINS_ONLY`. In all other cases, this argument must not be specified.
  final pulumi.Input<List<String>?>? privateDnsSpecifiedDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsRecordIpType': ?dnsRecordIpType,
      'privateDnsOnlyForInboundResolverEndpoint':
          ?privateDnsOnlyForInboundResolverEndpoint,
      'privateDnsPreference': ?privateDnsPreference,
      'privateDnsSpecifiedDomains': ?privateDnsSpecifiedDomains,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsRecordIpType: pulumi.decodeOptionalInput(
        map['dnsRecordIpType'],
        pulumi.decodeString,
      ),
      privateDnsOnlyForInboundResolverEndpoint: pulumi.decodeOptionalInput(
        map['privateDnsOnlyForInboundResolverEndpoint'],
        pulumi.decodeBool,
      ),
      privateDnsPreference: pulumi.decodeOptionalInput(
        map['privateDnsPreference'],
        pulumi.decodeString,
      ),
      privateDnsSpecifiedDomains: pulumi.decodeOptionalInput(
        map['privateDnsSpecifiedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
