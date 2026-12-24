// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dns_location_endpoints.dart';
import 'zero_trust_dns_location_max_ttl.dart';
import 'zero_trust_dns_location_network.dart';

/// {@template pulumi_index_zero_trust_dns_location_zero_trust_dns_location_args_doc}
/// The set of arguments for ZeroTrustDnsLocation.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dns_location_zero_trust_dns_location_args_doc}
class const ZeroTrustDnsLocationArgs({
  /// Specify the Cloudflare account identifier.
  required final pulumi.Input<String> accountId,

  /// Indicate whether this location is the default location.
  final pulumi.Input<bool?>? clientDefault,

  /// Enable DNS64 synthesis for DNS queries matched to this location. When updating a location, omitting this field resets it to false.
  final pulumi.Input<bool?>? dns64Enabled,

  /// Specify the identifier of the pair of IPv4 addresses assigned to this location. When creating a location, if this field is absent or set to null, the pair of shared IPv4 addresses (0e4a32c6-6fb8-4858-9296-98f51631e8e6) is auto-assigned. When updating a location, if this field is absent or set to null, the pre-assigned pair remains unchanged.
  final pulumi.Input<String?>? dnsDestinationIpsId,

  /// Indicate whether the location must resolve EDNS queries.
  final pulumi.Input<bool?>? ecsSupport,

  /// Configure the destination endpoints for this location.
  final pulumi.Input<ZeroTrustDnsLocationEndpoints?>? endpoints,

  /// Controls how DNS response TTLs are capped for this location relative to the account `maxTtlSecs` setting. Omitting `maxTtl` on update resets it to `inherit`.
  final pulumi.Input<ZeroTrustDnsLocationMaxTtl?>? maxTtl,

  /// Specify the location name.
  required final pulumi.Input<String> name,

  /// Specify the list of network ranges from which requests at this location originate. The list takes effect only if it is non-empty and the IPv4 endpoint is enabled for this location.
  final pulumi.Input<List<ZeroTrustDnsLocationNetwork>?>? networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'clientDefault': ?clientDefault,
      'dns64Enabled': ?dns64Enabled,
      'dnsDestinationIpsId': ?dnsDestinationIpsId,
      'ecsSupport': ?ecsSupport,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDnsLocationEndpoints,
            Map<String, dynamic>
          >(endpoints, (value) => value.toMap()),
      'maxTtl':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDnsLocationMaxTtl,
            Map<String, dynamic>
          >(maxTtl, (value) => value.toMap()),
      'name': name,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      clientDefault: pulumi.decodeOptionalInput(
        map['clientDefault'],
        pulumi.decodeBool,
      ),
      dns64Enabled: pulumi.decodeOptionalInput(
        map['dns64Enabled'],
        pulumi.decodeBool,
      ),
      dnsDestinationIpsId: pulumi.decodeOptionalInput(
        map['dnsDestinationIpsId'],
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
      maxTtl: pulumi.decodeOptionalObjectInput(
        map['maxTtl'],
        ZeroTrustDnsLocationMaxTtl.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustDnsLocationNetwork.fromMap),
      ),
    );
  }
}
