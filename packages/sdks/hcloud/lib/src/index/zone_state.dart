// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_authoritative_nameservers.dart';
import 'zone_primary_nameserver.dart';

/// Input properties used for looking up and filtering Zone resources.
class const ZoneState({
  /// Authoritative nameservers of the Zone.
  final pulumi.Input<ZoneAuthoritativeNameservers?>? authoritativeNameservers,

  /// Whether delete protection is enabled.
  final pulumi.Input<bool?>? deleteProtection,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Mode of the Zone.
  final pulumi.Input<String?>? mode,

  /// Name of the Zone.
  final pulumi.Input<String?>? name,

  /// Primary nameservers of the Zone. Forbidden when mode is primary and required when mode is secondary.
  final pulumi.Input<List<ZonePrimaryNameserver>?>? primaryNameservers,

  /// Registrar of the Zone.
  final pulumi.Input<String?>? registrar,

  /// Default Time To Live (TTL) of the Zone.
  final pulumi.Input<int?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authoritativeNameservers':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneAuthoritativeNameservers,
            Map<String, dynamic>
          >(authoritativeNameservers, (value) => value.toMap()),
      'deleteProtection': ?deleteProtection,
      'labels': ?labels,
      'mode': ?mode,
      'name': ?name,
      'primaryNameservers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZonePrimaryNameserver>,
            List<Map<String, dynamic>>
          >(
            primaryNameservers,
            (value) =>
                pulumi.Input.encodeList<
                  ZonePrimaryNameserver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registrar': ?registrar,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authoritativeNameservers: pulumi.decodeOptionalObjectInput(
        map['authoritativeNameservers'],
        ZoneAuthoritativeNameservers.fromMap,
      ),
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryNameservers: pulumi.decodeOptionalInput(
        map['primaryNameservers'],
        (value) =>
            pulumi.decodeObjectList(value, ZonePrimaryNameserver.fromMap),
      ),
      registrar: pulumi.decodeOptionalInput(
        map['registrar'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
