// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dns_location_endpoints.dart';
import 'zero_trust_dns_location_max_ttl.dart';
import 'zero_trust_dns_location_network.dart';

/// Input properties used for looking up and filtering ZeroTrustDnsLocation resources.
class const ZeroTrustDnsLocationState({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,

  /// Indicate whether this location is the default location.
  final pulumi.Input<bool?>? clientDefault,
  final pulumi.Input<String?>? createdAt,

  /// Enable DNS64 synthesis for DNS queries matched to this location. When updating a location, omitting this field resets it to false.
  final pulumi.Input<bool?>? dns64Enabled,

  /// Specify the identifier of the pair of IPv4 addresses assigned to this location. When creating a location, if this field is absent or set to null, the pair of shared IPv4 addresses (0e4a32c6-6fb8-4858-9296-98f51631e8e6) is auto-assigned. When updating a location, if this field is absent or set to null, the pre-assigned pair remains unchanged.
  final pulumi.Input<String?>? dnsDestinationIpsId,

  /// Specify the UUID of the IPv6 block brought to the gateway so that this location's IPv6 address is allocated from the Bring Your Own IPv6 (BYOIPv6) block rather than the standard Cloudflare IPv6 block.
  final pulumi.Input<String?>? dnsDestinationIpv6BlockId,

  /// Specify the DNS over HTTPS domain that receives DNS requests. Gateway automatically generates this value.
  final pulumi.Input<String?>? dohSubdomain,

  /// Indicate whether the location must resolve EDNS queries.
  final pulumi.Input<bool?>? ecsSupport,

  /// Configure the destination endpoints for this location.
  final pulumi.Input<ZeroTrustDnsLocationEndpoints?>? endpoints,

  /// Defines the automatically generated IPv6 destination IP assigned to this location. Gateway counts all DNS requests sent to this IP as requests under this location.
  final pulumi.Input<String?>? ip,

  /// Show the primary destination IPv4 address from the pair identified dns*destination*ips_id. This field read-only.
  final pulumi.Input<String?>? ipv4Destination,

  /// Show the backup destination IPv4 address from the pair identified dns*destination*ips_id. This field read-only.
  final pulumi.Input<String?>? ipv4DestinationBackup,

  /// Controls how DNS response TTLs are capped for this location relative to the account `maxTtlSecs` setting. Omitting `maxTtl` on update resets it to `inherit`.
  final pulumi.Input<ZeroTrustDnsLocationMaxTtl?>? maxTtl,

  /// Specify the location name.
  final pulumi.Input<String?>? name,

  /// Specify the list of network ranges from which requests at this location originate. The list takes effect only if it is non-empty and the IPv4 endpoint is enabled for this location.
  final pulumi.Input<List<ZeroTrustDnsLocationNetwork>?>? networks,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'clientDefault': ?clientDefault,
      'createdAt': ?createdAt,
      'dns64Enabled': ?dns64Enabled,
      'dnsDestinationIpsId': ?dnsDestinationIpsId,
      'dnsDestinationIpv6BlockId': ?dnsDestinationIpv6BlockId,
      'dohSubdomain': ?dohSubdomain,
      'ecsSupport': ?ecsSupport,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDnsLocationEndpoints,
            Map<String, dynamic>
          >(endpoints, (value) => value.toMap()),
      'ip': ?ip,
      'ipv4Destination': ?ipv4Destination,
      'ipv4DestinationBackup': ?ipv4DestinationBackup,
      'maxTtl':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDnsLocationMaxTtl,
            Map<String, dynamic>
          >(maxTtl, (value) => value.toMap()),
      'name': ?name,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDnsLocationNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDnsLocationNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      clientDefault: pulumi.decodeOptionalInput(
        map['clientDefault'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dns64Enabled: pulumi.decodeOptionalInput(
        map['dns64Enabled'],
        pulumi.decodeBool,
      ),
      dnsDestinationIpsId: pulumi.decodeOptionalInput(
        map['dnsDestinationIpsId'],
        pulumi.decodeString,
      ),
      dnsDestinationIpv6BlockId: pulumi.decodeOptionalInput(
        map['dnsDestinationIpv6BlockId'],
        pulumi.decodeString,
      ),
      dohSubdomain: pulumi.decodeOptionalInput(
        map['dohSubdomain'],
        pulumi.decodeString,
      ),
      ecsSupport: pulumi.decodeOptionalInput(
        map['ecsSupport'],
        pulumi.decodeBool,
      ),
      endpoints: pulumi.decodeOptionalObjectInput(
        map['endpoints'],
        ZeroTrustDnsLocationEndpoints.fromMap,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      ipv4Destination: pulumi.decodeOptionalInput(
        map['ipv4Destination'],
        pulumi.decodeString,
      ),
      ipv4DestinationBackup: pulumi.decodeOptionalInput(
        map['ipv4DestinationBackup'],
        pulumi.decodeString,
      ),
      maxTtl: pulumi.decodeOptionalObjectInput(
        map['maxTtl'],
        ZeroTrustDnsLocationMaxTtl.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustDnsLocationNetwork.fromMap),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
