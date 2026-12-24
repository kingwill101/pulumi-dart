// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_primary_nameserver.dart';

/// {@template pulumi_index_zone_zone_args_doc}
/// The set of arguments for Zone.
/// {@endtemplate}
/// {@macro pulumi_index_zone_zone_args_doc}
class const ZoneArgs({
  /// Whether delete protection is enabled.
  final pulumi.Input<bool?>? deleteProtection,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Mode of the Zone.
  required final pulumi.Input<String> mode,

  /// Name of the Zone.
  final pulumi.Input<String?>? name,

  /// Primary nameservers of the Zone. Forbidden when mode is primary and required when mode is secondary.
  final pulumi.Input<List<ZonePrimaryNameserver>?>? primaryNameservers,

  /// Default Time To Live (TTL) of the Zone.
  final pulumi.Input<int?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': ?deleteProtection,
      'labels': ?labels,
      'mode': mode,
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
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryNameservers: pulumi.decodeOptionalInput(
        map['primaryNameservers'],
        (value) =>
            pulumi.decodeObjectList(value, ZonePrimaryNameserver.fromMap),
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
