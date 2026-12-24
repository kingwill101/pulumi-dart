// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRecordSet.
class const GetRecordSetResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? managedZone,
  final String? name,
  final String? project,

  /// The string data for the records in this record set.
  final List<String>? rrdatas,

  /// The time-to-live of this record set (seconds).
  final int? ttl,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'managedZone': ?managedZone,
      'name': ?name,
      'project': ?project,
      'rrdatas': ?rrdatas,
      'ttl': ?ttl,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedZone: pulumi.decodeOptional(
        map['managedZone'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      rrdatas: pulumi.decodeOptional(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
