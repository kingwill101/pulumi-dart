// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_mx_record_record.dart';

/// Result data returned by getMxRecord.
class const GetMxRecordResult({
  /// The FQDN of the Private DNS MX Record.
  final String? fqdn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// A list of values that make up the MX record. Each `record` block supports fields documented below.
  final List<GetMxRecordRecord>? records,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The Time To Live (TTL) of the Private DNS record in seconds.
  final int? ttl,
  final String? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'id': ?id,
      'name': ?name,
      'records': ?switch (records) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMxRecordRecord, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'ttl': ?ttl,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      records: pulumi.decodeOptional(
        map['records'],
        (value) => pulumi.decodeObjectList(value, GetMxRecordRecord.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeInt),
      zoneName: pulumi.decodeOptional(map['zoneName'], pulumi.decodeString),
    );
  }
}
