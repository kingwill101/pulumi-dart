// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dns_locations_result_endpoints.dart';
import 'get_zero_trust_dns_locations_result_max_ttl.dart';
import 'get_zero_trust_dns_locations_result_network.dart';

class const GetZeroTrustDnsLocationsResult({
  /// Indicate whether this location is the default location.
  required final pulumi.Input<bool> clientDefault,
  required final pulumi.Input<String> createdAt,

  /// Enable DNS64 synthesis for DNS queries matched to this location. When updating a location, omitting this field resets it to false.
  required final pulumi.Input<bool> dns64Enabled,

  /// Indicate the identifier of the pair of IPv4 addresses assigned to this location.
  required final pulumi.Input<String> dnsDestinationIpsId,

  /// Specify the UUID of the IPv6 block brought to the gateway so that this location's IPv6 address is allocated from the Bring Your Own IPv6 (BYOIPv6) block rather than the standard Cloudflare IPv6 block.
  required final pulumi.Input<String> dnsDestinationIpv6BlockId,

  /// Specify the DNS over HTTPS domain that receives DNS requests. Gateway automatically generates this value.
  required final pulumi.Input<String> dohSubdomain,

  /// Indicate whether the location must resolve EDNS queries.
  required final pulumi.Input<bool> ecsSupport,

  /// Configure the destination endpoints for this location.
  required final pulumi.Input<GetZeroTrustDnsLocationsResultEndpoints>
  endpoints,
  required final pulumi.Input<String> id,

  /// Defines the automatically generated IPv6 destination IP assigned to this location. Gateway counts all DNS requests sent to this IP as requests under this location.
  required final pulumi.Input<String> ip,

  /// Show the primary destination IPv4 address from the pair identified dns_destination_ips_id. This field read-only.
  required final pulumi.Input<String> ipv4Destination,

  /// Show the backup destination IPv4 address from the pair identified dns_destination_ips_id. This field read-only.
  required final pulumi.Input<String> ipv4DestinationBackup,

  /// Controls how DNS response TTLs are capped for this location relative to the account `maxTtlSecs` setting. Omitting `maxTtl` on update resets it to `inherit`.
  required final pulumi.Input<GetZeroTrustDnsLocationsResultMaxTtl> maxTtl,

  /// Specify the location name.
  required final pulumi.Input<String> name,

  /// Specify the list of network ranges from which requests at this location originate. The list takes effect only if it is non-empty and the IPv4 endpoint is enabled for this location.
  required final pulumi.Input<List<GetZeroTrustDnsLocationsResultNetwork>>
  networks,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientDefault': clientDefault,
      'createdAt': createdAt,
      'dns64Enabled': dns64Enabled,
      'dnsDestinationIpsId': dnsDestinationIpsId,
      'dnsDestinationIpv6BlockId': dnsDestinationIpv6BlockId,
      'dohSubdomain': dohSubdomain,
      'ecsSupport': ecsSupport,
      'endpoints':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationsResultEndpoints,
            Map<String, dynamic>
          >(endpoints, (value) => value.toMap()),
      'id': id,
      'ip': ip,
      'ipv4Destination': ipv4Destination,
      'ipv4DestinationBackup': ipv4DestinationBackup,
      'maxTtl':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationsResultMaxTtl,
            Map<String, dynamic>
          >(maxTtl, (value) => value.toMap()),
      'name': name,
      'networks':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDnsLocationsResultNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDnsLocationsResultNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientDefault: pulumi.decodeInput(
        map['clientDefault'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dns64Enabled: pulumi.decodeInput(map['dns64Enabled'], pulumi.decodeBool),
      dnsDestinationIpsId: pulumi.decodeInput(
        map['dnsDestinationIpsId'],
        pulumi.decodeString,
      ),
      dnsDestinationIpv6BlockId: pulumi.decodeInput(
        map['dnsDestinationIpv6BlockId'],
        pulumi.decodeString,
      ),
      dohSubdomain: pulumi.decodeInput(
        map['dohSubdomain'],
        pulumi.decodeString,
      ),
      ecsSupport: pulumi.decodeInput(map['ecsSupport'], pulumi.decodeBool),
      endpoints: pulumi.decodeObjectInput(
        map['endpoints'],
        GetZeroTrustDnsLocationsResultEndpoints.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      ipv4Destination: pulumi.decodeInput(
        map['ipv4Destination'],
        pulumi.decodeString,
      ),
      ipv4DestinationBackup: pulumi.decodeInput(
        map['ipv4DestinationBackup'],
        pulumi.decodeString,
      ),
      maxTtl: pulumi.decodeObjectInput(
        map['maxTtl'],
        GetZeroTrustDnsLocationsResultMaxTtl.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networks: pulumi.decodeInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDnsLocationsResultNetwork.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
