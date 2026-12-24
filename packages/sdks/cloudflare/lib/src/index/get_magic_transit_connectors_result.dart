// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_connectors_result_device.dart';

class const GetMagicTransitConnectorsResult({
  required final pulumi.Input<bool> activated,
  required final pulumi.Input<GetMagicTransitConnectorsResultDevice> device,
  required final pulumi.Input<String> id,

  /// Allowed days of the week for upgrades. Default is all days.
  required final pulumi.Input<List<String>> interruptWindowDaysOfWeeks,
  required final pulumi.Input<double> interruptWindowDurationHours,

  /// List of dates (YYYY-MM-DD) when upgrades are blocked.
  required final pulumi.Input<List<String>> interruptWindowEmbargoDates,
  required final pulumi.Input<double> interruptWindowHourOfDay,
  required final pulumi.Input<String> lastHeartbeat,
  required final pulumi.Input<String> lastSeenVersion,
  required final pulumi.Input<String> lastUpdated,
  required final pulumi.Input<String> licenseKey,
  required final pulumi.Input<String> notes,
  required final pulumi.Input<String> timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activated': activated,
      'device':
          pulumi.Input.mapInputValue<
            GetMagicTransitConnectorsResultDevice,
            Map<String, dynamic>
          >(device, (value) => value.toMap()),
      'id': id,
      'interruptWindowDaysOfWeeks': interruptWindowDaysOfWeeks,
      'interruptWindowDurationHours': interruptWindowDurationHours,
      'interruptWindowEmbargoDates': interruptWindowEmbargoDates,
      'interruptWindowHourOfDay': interruptWindowHourOfDay,
      'lastHeartbeat': lastHeartbeat,
      'lastSeenVersion': lastSeenVersion,
      'lastUpdated': lastUpdated,
      'licenseKey': licenseKey,
      'notes': notes,
      'timezone': timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activated: pulumi.decodeInput(map['activated'], pulumi.decodeBool),
      device: pulumi.decodeObjectInput(
        map['device'],
        GetMagicTransitConnectorsResultDevice.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      interruptWindowDaysOfWeeks: pulumi.decodeInput(
        map['interruptWindowDaysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      interruptWindowDurationHours: pulumi.decodeInput(
        map['interruptWindowDurationHours'],
        pulumi.decodeNumber,
      ),
      interruptWindowEmbargoDates: pulumi.decodeInput(
        map['interruptWindowEmbargoDates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      interruptWindowHourOfDay: pulumi.decodeInput(
        map['interruptWindowHourOfDay'],
        pulumi.decodeNumber,
      ),
      lastHeartbeat: pulumi.decodeInput(
        map['lastHeartbeat'],
        pulumi.decodeString,
      ),
      lastSeenVersion: pulumi.decodeInput(
        map['lastSeenVersion'],
        pulumi.decodeString,
      ),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      licenseKey: pulumi.decodeInput(map['licenseKey'], pulumi.decodeString),
      notes: pulumi.decodeInput(map['notes'], pulumi.decodeString),
      timezone: pulumi.decodeInput(map['timezone'], pulumi.decodeString),
    );
  }
}
