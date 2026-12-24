// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpcEndpointDnsOption({
  /// DNS records created for the endpoint.
  required final pulumi.Input<String> dnsRecordIpType,

  /// Whether to enable private DNS only for inbound endpoints.
  required final pulumi.Input<bool> privateDnsOnlyForInboundResolverEndpoint,

  /// Preference for which private domains have a private hosted zone created for and associated with the specified VPC.
  required final pulumi.Input<String> privateDnsPreference,

  /// List of private domains to create private hosted zones for and associate with the specified VPC.
  required final pulumi.Input<List<String>> privateDnsSpecifiedDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsRecordIpType': dnsRecordIpType,
      'privateDnsOnlyForInboundResolverEndpoint':
          privateDnsOnlyForInboundResolverEndpoint,
      'privateDnsPreference': privateDnsPreference,
      'privateDnsSpecifiedDomains': privateDnsSpecifiedDomains,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsRecordIpType: pulumi.decodeInput(
        map['dnsRecordIpType'],
        pulumi.decodeString,
      ),
      privateDnsOnlyForInboundResolverEndpoint: pulumi.decodeInput(
        map['privateDnsOnlyForInboundResolverEndpoint'],
        pulumi.decodeBool,
      ),
      privateDnsPreference: pulumi.decodeInput(
        map['privateDnsPreference'],
        pulumi.decodeString,
      ),
      privateDnsSpecifiedDomains: pulumi.decodeInput(
        map['privateDnsSpecifiedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
