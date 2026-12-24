// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPtrRecord.
class const GetPtrRecordResult({
  /// The FQDN of the Private DNS PTR Record.
  final String? fqdn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// List of Fully Qualified Domain Names.
  final List<String>? records,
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
      'records': ?records,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
