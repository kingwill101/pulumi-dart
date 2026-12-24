// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSoaRecord.
class const GetSoaRecordResult({
  /// The email contact for the SOA record.
  final String? email,

  /// The expire time for the SOA record.
  final int? expireTime,

  /// The FQDN of the Private DNS SOA Record.
  final String? fqdn,

  /// The domain name of the authoritative name server for the SOA record.
  final String? hostName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The minimum Time To Live for the SOA record. By convention, it is used to determine the negative caching duration.
  final int? minimumTtl,

  /// The name of the Private DNS SOA Record.
  final String? name,

  /// The refresh time for the SOA record.
  final int? refreshTime,
  final String? resourceGroupName,

  /// The retry time for the SOA record.
  final int? retryTime,

  /// The serial number for the SOA record.
  final int? serialNumber,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The Time To Live (TTL) of the Private DNS record in seconds.
  final int? ttl,
  final String? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'expireTime': ?expireTime,
      'fqdn': ?fqdn,
      'hostName': ?hostName,
      'id': ?id,
      'minimumTtl': ?minimumTtl,
      'name': ?name,
      'refreshTime': ?refreshTime,
      'resourceGroupName': ?resourceGroupName,
      'retryTime': ?retryTime,
      'serialNumber': ?serialNumber,
      'tags': ?tags,
      'ttl': ?ttl,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeInt),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      minimumTtl: pulumi.decodeOptional(map['minimumTtl'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      refreshTime: pulumi.decodeOptional(map['refreshTime'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retryTime: pulumi.decodeOptional(map['retryTime'], pulumi.decodeInt),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeInt,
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
