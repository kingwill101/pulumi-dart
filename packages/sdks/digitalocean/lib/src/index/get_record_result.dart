// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRecord.
class const GetRecordResult({
  /// Variable data depending on record type. For example, the "data" value for an A record would be the IPv4 address to which the domain will be mapped. For a CAA record, it would contain the domain name of the CA being granted permission to issue certificates.
  final String? data,
  final String? domain,

  /// An unsigned integer between 0-255 used for CAA records.
  final int? flags,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The port for SRV records.
  final int? port,

  /// The priority for SRV and MX records.
  final int? priority,

  /// The parameter tag for CAA records.
  final String? tag,

  /// This value is the time to live for the record, in seconds. This defines the time frame that clients can cache queried information before a refresh should be requested.
  final int? ttl,

  /// The type of the DNS record.
  final String? type,

  /// The weight for SRV records.
  final int? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?data,
      'domain': ?domain,
      'flags': ?flags,
      'id': ?id,
      'name': ?name,
      'port': ?port,
      'priority': ?priority,
      'tag': ?tag,
      'ttl': ?ttl,
      'type': ?type,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptional(map['data'], pulumi.decodeString),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      flags: pulumi.decodeOptional(map['flags'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      tag: pulumi.decodeOptional(map['tag'], pulumi.decodeString),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      weight: pulumi.decodeOptional(map['weight'], pulumi.decodeInt),
    );
  }
}
