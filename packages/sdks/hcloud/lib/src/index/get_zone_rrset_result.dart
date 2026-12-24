// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_rrset_record.dart';

/// Result data returned by getZoneRrset.
class const GetZoneRrsetResult({
  /// Whether change protection is enabled.
  final bool? changeProtection,

  /// ID of the Zone RRSet.
  final String? id,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels,

  /// Name of the Zone RRSet.
  final String? name,

  /// Records of the Zone RRSet.
  final List<GetZoneRrsetRecord>? records,

  /// Time To Live (TTL) of the Zone RRSet.
  final int? ttl,

  /// Type of the Zone RRSet.
  final String? type,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final String? withSelector,

  /// ID or Name of the parent Zone.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeProtection': ?changeProtection,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'records': ?switch (records) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetZoneRrsetRecord, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ttl': ?ttl,
      'type': ?type,
      'withSelector': ?withSelector,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeProtection: pulumi.decodeOptional(
        map['changeProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      records: pulumi.decodeOptional(
        map['records'],
        (value) => pulumi.decodeObjectList(value, GetZoneRrsetRecord.fromMap),
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
