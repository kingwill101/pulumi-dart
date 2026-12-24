// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DnsZoneTransfersOutgoing resources.
class const DnsZoneTransfersOutgoingState({
  /// The time for a specific event.
  final pulumi.Input<String?>? checkedTime,

  /// The time for a specific event.
  final pulumi.Input<String?>? createdTime,

  /// The time for a specific event.
  final pulumi.Input<String?>? lastTransferredTime,

  /// Zone name.
  final pulumi.Input<String?>? name,

  /// A list of peer tags.
  final pulumi.Input<List<String>?>? peers,

  /// The serial number of the SOA for the given zone.
  final pulumi.Input<double?>? soaSerial,
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkedTime': ?checkedTime,
      'createdTime': ?createdTime,
      'lastTransferredTime': ?lastTransferredTime,
      'name': ?name,
      'peers': ?peers,
      'soaSerial': ?soaSerial,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkedTime: pulumi.decodeOptionalInput(
        map['checkedTime'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      lastTransferredTime: pulumi.decodeOptionalInput(
        map['lastTransferredTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peers: pulumi.decodeOptionalInput(
        map['peers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      soaSerial: pulumi.decodeOptionalInput(
        map['soaSerial'],
        pulumi.decodeNumber,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
