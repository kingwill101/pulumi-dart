// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_rrsets_rrset_record.dart';

class const GetZoneRrsetsRrset({
  /// Whether change protection is enabled.
  required final pulumi.Input<bool> changeProtection,

  /// ID of the Zone RRSet.
  required final pulumi.Input<String> id,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Name of the Zone RRSet.
  required final pulumi.Input<String> name,

  /// Records of the Zone RRSet.
  required final pulumi.Input<List<GetZoneRrsetsRrsetRecord>> records,

  /// Time To Live (TTL) of the Zone RRSet.
  required final pulumi.Input<int> ttl,

  /// Type of the Zone RRSet.
  required final pulumi.Input<String> type,

  /// ID or Name of the parent Zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeProtection': changeProtection,
      'id': id,
      'labels': labels,
      'name': name,
      'records':
          pulumi.Input.mapInputValue<
            List<GetZoneRrsetsRrsetRecord>,
            List<Map<String, dynamic>>
          >(
            records,
            (value) =>
                pulumi.Input.encodeList<
                  GetZoneRrsetsRrsetRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ttl': ttl,
      'type': type,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeProtection: pulumi.decodeInput(
        map['changeProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      records: pulumi.decodeInput(
        map['records'],
        (value) =>
            pulumi.decodeObjectList(value, GetZoneRrsetsRrsetRecord.fromMap),
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
