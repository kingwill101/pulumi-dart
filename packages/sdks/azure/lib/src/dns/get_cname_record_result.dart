// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCnameRecord.
class const GetCnameRecordResult({
  /// The FQDN of the DNS CName Record.
  final String? fqdn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The target of the CNAME.
  final String? record,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The Azure resource id of the target object from where the dns resource value is taken.
  final String? targetResourceId,

  /// The Time To Live (TTL) of the DNS record in seconds.
  final int? ttl,
  final String? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'id': ?id,
      'name': ?name,
      'record': ?record,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'targetResourceId': ?targetResourceId,
      'ttl': ?ttl,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      record: pulumi.decodeOptional(map['record'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceId: pulumi.decodeOptional(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeInt),
      zoneName: pulumi.decodeOptional(map['zoneName'], pulumi.decodeString),
    );
  }
}
