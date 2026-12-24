// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zones_zone_authoritative_nameservers.dart';
import 'get_zones_zone_primary_nameserver.dart';

class const GetZonesZone({
  /// Authoritative nameservers of the Zone.
  required final pulumi.Input<GetZonesZoneAuthoritativeNameservers>
  authoritativeNameservers,

  /// Whether delete protection is enabled.
  required final pulumi.Input<bool> deleteProtection,

  /// ID of the Zone.
  required final pulumi.Input<int> id,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Mode of the Zone.
  required final pulumi.Input<String> mode,

  /// Name of the Zone.
  required final pulumi.Input<String> name,

  /// Primary nameservers of the Zone.
  required final pulumi.Input<List<GetZonesZonePrimaryNameserver>>
  primaryNameservers,

  /// Registrar of the Zone.
  required final pulumi.Input<String> registrar,

  /// Default Time To Live (TTL) of the Zone.
  required final pulumi.Input<int> ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authoritativeNameservers':
          pulumi.Input.mapInputValue<
            GetZonesZoneAuthoritativeNameservers,
            Map<String, dynamic>
          >(authoritativeNameservers, (value) => value.toMap()),
      'deleteProtection': deleteProtection,
      'id': id,
      'labels': labels,
      'mode': mode,
      'name': name,
      'primaryNameservers':
          pulumi.Input.mapInputValue<
            List<GetZonesZonePrimaryNameserver>,
            List<Map<String, dynamic>>
          >(
            primaryNameservers,
            (value) =>
                pulumi.Input.encodeList<
                  GetZonesZonePrimaryNameserver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registrar': registrar,
      'ttl': ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authoritativeNameservers: pulumi.decodeObjectInput(
        map['authoritativeNameservers'],
        GetZonesZoneAuthoritativeNameservers.fromMap,
      ),
      deleteProtection: pulumi.decodeInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primaryNameservers: pulumi.decodeInput(
        map['primaryNameservers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZonesZonePrimaryNameserver.fromMap,
        ),
      ),
      registrar: pulumi.decodeInput(map['registrar'], pulumi.decodeString),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
