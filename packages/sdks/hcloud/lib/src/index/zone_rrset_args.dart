// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_rrset_record.dart';

/// {@template pulumi_index_zone_rrset_zone_rrset_args_doc}
/// The set of arguments for ZoneRrset.
/// {@endtemplate}
/// {@macro pulumi_index_zone_rrset_zone_rrset_args_doc}
class const ZoneRrsetArgs({
  /// Whether change protection is enabled.
  final pulumi.Input<bool?>? changeProtection,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Zone RRSet.
  final pulumi.Input<String?>? name,

  /// Records of the Zone RRSet.
  required final pulumi.Input<List<ZoneRrsetRecord>> records,

  /// Time To Live (TTL) of the Zone RRSet.
  final pulumi.Input<int?>? ttl,

  /// Type of the Zone RRSet.
  required final pulumi.Input<String> type,

  /// ID or Name of the parent Zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeProtection': ?changeProtection,
      'labels': ?labels,
      'name': ?name,
      'records':
          pulumi.Input.mapInputValue<
            List<ZoneRrsetRecord>,
            List<Map<String, dynamic>>
          >(
            records,
            (value) =>
                pulumi.Input.encodeList<ZoneRrsetRecord, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ttl': ?ttl,
      'type': type,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeProtection: pulumi.decodeOptionalInput(
        map['changeProtection'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      records: pulumi.decodeInput(
        map['records'],
        (value) => pulumi.decodeObjectList(value, ZoneRrsetRecord.fromMap),
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
