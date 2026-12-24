// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dns_location_endpoints.dart';
import 'get_zero_trust_dns_location_filter.dart';
import 'get_zero_trust_dns_location_max_ttl.dart';
import 'get_zero_trust_dns_location_network.dart';

/// Result data returned by getZeroTrustDnsLocation.
class const GetZeroTrustDnsLocationResult({
  final String? accountId,
  final bool? clientDefault,
  final String? createdAt,
  final bool? dns64Enabled,
  final String? dnsDestinationIpsId,
  final String? dnsDestinationIpv6BlockId,
  final String? dohSubdomain,
  final bool? ecsSupport,
  final GetZeroTrustDnsLocationEndpoints? endpoints,
  final GetZeroTrustDnsLocationFilter? filter,
  final String? id,
  final String? ip,
  final String? ipv4Destination,
  final String? ipv4DestinationBackup,
  final String? locationId,
  final GetZeroTrustDnsLocationMaxTtl? maxTtl,
  final String? name,
  final List<GetZeroTrustDnsLocationNetwork>? networks,
  final String? updatedAt,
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
      'endpoints': ?endpoints?.toMap(),
      'filter': ?filter?.toMap(),
      'id': ?id,
      'ip': ?ip,
      'ipv4Destination': ?ipv4Destination,
      'ipv4DestinationBackup': ?ipv4DestinationBackup,
      'locationId': ?locationId,
      'maxTtl': ?maxTtl?.toMap(),
      'name': ?name,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDnsLocationNetwork,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      clientDefault: pulumi.decodeOptional(
        map['clientDefault'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dns64Enabled: pulumi.decodeOptional(
        map['dns64Enabled'],
        pulumi.decodeBool,
      ),
      dnsDestinationIpsId: pulumi.decodeOptional(
        map['dnsDestinationIpsId'],
        pulumi.decodeString,
      ),
      dnsDestinationIpv6BlockId: pulumi.decodeOptional(
        map['dnsDestinationIpv6BlockId'],
        pulumi.decodeString,
      ),
      dohSubdomain: pulumi.decodeOptional(
        map['dohSubdomain'],
        pulumi.decodeString,
      ),
      ecsSupport: pulumi.decodeOptional(map['ecsSupport'], pulumi.decodeBool),
      endpoints: pulumi.decodeNullableObject(
        map['endpoints'],
        GetZeroTrustDnsLocationEndpoints.fromMap,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustDnsLocationFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ip: pulumi.decodeOptional(map['ip'], pulumi.decodeString),
      ipv4Destination: pulumi.decodeOptional(
        map['ipv4Destination'],
        pulumi.decodeString,
      ),
      ipv4DestinationBackup: pulumi.decodeOptional(
        map['ipv4DestinationBackup'],
        pulumi.decodeString,
      ),
      locationId: pulumi.decodeOptional(map['locationId'], pulumi.decodeString),
      maxTtl: pulumi.decodeNullableObject(
        map['maxTtl'],
        GetZeroTrustDnsLocationMaxTtl.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDnsLocationNetwork.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
