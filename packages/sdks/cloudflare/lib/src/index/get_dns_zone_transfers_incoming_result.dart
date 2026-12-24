// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDnsZoneTransfersIncoming.
class const GetDnsZoneTransfersIncomingResult({
  /// How often should a secondary zone auto refresh regardless of DNS NOTIFY.
  /// Not applicable for primary zones.
  final double? autoRefreshSeconds,

  /// The time for a specific event.
  final String? checkedTime,

  /// The time for a specific event.
  final String? createdTime,

  /// The ID of this resource.
  final String? id,

  /// The time for a specific event.
  final String? modifiedTime,

  /// Zone name.
  final String? name,

  /// A list of peer tags.
  final List<String>? peers,

  /// The serial number of the SOA for the given zone.
  final double? soaSerial,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRefreshSeconds': ?autoRefreshSeconds,
      'checkedTime': ?checkedTime,
      'createdTime': ?createdTime,
      'id': ?id,
      'modifiedTime': ?modifiedTime,
      'name': ?name,
      'peers': ?peers,
      'soaSerial': ?soaSerial,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRefreshSeconds: pulumi.decodeOptional(
        map['autoRefreshSeconds'],
        pulumi.decodeNumber,
      ),
      checkedTime: pulumi.decodeOptional(
        map['checkedTime'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedTime: pulumi.decodeOptional(
        map['modifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peers: pulumi.decodeOptional(
        map['peers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      soaSerial: pulumi.decodeOptional(map['soaSerial'], pulumi.decodeNumber),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
