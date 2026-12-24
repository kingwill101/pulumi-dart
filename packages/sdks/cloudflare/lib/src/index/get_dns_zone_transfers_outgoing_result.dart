// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDnsZoneTransfersOutgoing.
class const GetDnsZoneTransfersOutgoingResult({
  /// The time for a specific event.
  final String? checkedTime,

  /// The time for a specific event.
  final String? createdTime,

  /// The ID of this resource.
  final String? id,

  /// The time for a specific event.
  final String? lastTransferredTime,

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
      'checkedTime': ?checkedTime,
      'createdTime': ?createdTime,
      'id': ?id,
      'lastTransferredTime': ?lastTransferredTime,
      'name': ?name,
      'peers': ?peers,
      'soaSerial': ?soaSerial,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkedTime: pulumi.decodeOptional(
        map['checkedTime'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastTransferredTime: pulumi.decodeOptional(
        map['lastTransferredTime'],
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
