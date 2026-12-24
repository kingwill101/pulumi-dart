// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_authoritative_nameservers.dart';
import 'get_zone_primary_nameserver.dart';

/// Result data returned by getZone.
class const GetZoneResult({
  /// Authoritative nameservers of the Zone.
  final GetZoneAuthoritativeNameservers? authoritativeNameservers,

  /// Whether delete protection is enabled.
  final bool? deleteProtection,

  /// ID of the Zone.
  final int? id,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels,

  /// Mode of the Zone.
  final String? mode,

  /// Name of the Zone.
  final String? name,

  /// Primary nameservers of the Zone.
  final List<GetZonePrimaryNameserver>? primaryNameservers,

  /// Registrar of the Zone.
  final String? registrar,

  /// Default Time To Live (TTL) of the Zone.
  final int? ttl,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authoritativeNameservers': ?authoritativeNameservers?.toMap(),
      'deleteProtection': ?deleteProtection,
      'id': ?id,
      'labels': ?labels,
      'mode': ?mode,
      'name': ?name,
      'primaryNameservers': ?switch (primaryNameservers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZonePrimaryNameserver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'registrar': ?registrar,
      'ttl': ?ttl,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authoritativeNameservers: pulumi.decodeNullableObject(
        map['authoritativeNameservers'],
        GetZoneAuthoritativeNameservers.fromMap,
      ),
      deleteProtection: pulumi.decodeOptional(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryNameservers: pulumi.decodeOptional(
        map['primaryNameservers'],
        (value) =>
            pulumi.decodeObjectList(value, GetZonePrimaryNameserver.fromMap),
      ),
      registrar: pulumi.decodeOptional(map['registrar'], pulumi.decodeString),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeInt),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
