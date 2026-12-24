// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DnsZoneTransfersIncoming resources.
class const DnsZoneTransfersIncomingState({
  /// How often should a secondary zone auto refresh regardless of DNS NOTIFY.
  /// Not applicable for primary zones.
  final pulumi.Input<double?>? autoRefreshSeconds,

  /// The time for a specific event.
  final pulumi.Input<String?>? checkedTime,

  /// The time for a specific event.
  final pulumi.Input<String?>? createdTime,

  /// The time for a specific event.
  final pulumi.Input<String?>? modifiedTime,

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
      'autoRefreshSeconds': ?autoRefreshSeconds,
      'checkedTime': ?checkedTime,
      'createdTime': ?createdTime,
      'modifiedTime': ?modifiedTime,
      'name': ?name,
      'peers': ?peers,
      'soaSerial': ?soaSerial,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRefreshSeconds: pulumi.decodeOptionalInput(
        map['autoRefreshSeconds'],
        pulumi.decodeNumber,
      ),
      checkedTime: pulumi.decodeOptionalInput(
        map['checkedTime'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      modifiedTime: pulumi.decodeOptionalInput(
        map['modifiedTime'],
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
