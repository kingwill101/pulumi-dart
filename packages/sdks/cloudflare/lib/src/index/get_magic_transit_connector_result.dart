// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_connector_device.dart';
import 'get_magic_transit_connector_filter.dart';

/// Result data returned by getMagicTransitConnector.
class const GetMagicTransitConnectorResult({
  final String? accountId,
  final bool? activated,
  final String? connectorId,
  final GetMagicTransitConnectorDevice? device,
  final GetMagicTransitConnectorFilter? filter,

  /// The ID of this resource.
  final String? id,

  /// Allowed days of the week for upgrades. Default is all days.
  final List<String>? interruptWindowDaysOfWeeks,
  final double? interruptWindowDurationHours,

  /// List of dates (YYYY-MM-DD) when upgrades are blocked.
  final List<String>? interruptWindowEmbargoDates,
  final double? interruptWindowHourOfDay,
  final String? lastHeartbeat,
  final String? lastSeenVersion,
  final String? lastUpdated,
  final String? licenseKey,
  final String? notes,
  final String? timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'activated': ?activated,
      'connectorId': ?connectorId,
      'device': ?device?.toMap(),
      'filter': ?filter?.toMap(),
      'id': ?id,
      'interruptWindowDaysOfWeeks': ?interruptWindowDaysOfWeeks,
      'interruptWindowDurationHours': ?interruptWindowDurationHours,
      'interruptWindowEmbargoDates': ?interruptWindowEmbargoDates,
      'interruptWindowHourOfDay': ?interruptWindowHourOfDay,
      'lastHeartbeat': ?lastHeartbeat,
      'lastSeenVersion': ?lastSeenVersion,
      'lastUpdated': ?lastUpdated,
      'licenseKey': ?licenseKey,
      'notes': ?notes,
      'timezone': ?timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      activated: pulumi.decodeOptional(map['activated'], pulumi.decodeBool),
      connectorId: pulumi.decodeOptional(
        map['connectorId'],
        pulumi.decodeString,
      ),
      device: pulumi.decodeNullableObject(
        map['device'],
        GetMagicTransitConnectorDevice.fromMap,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetMagicTransitConnectorFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interruptWindowDaysOfWeeks: pulumi.decodeOptional(
        map['interruptWindowDaysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      interruptWindowDurationHours: pulumi.decodeOptional(
        map['interruptWindowDurationHours'],
        pulumi.decodeNumber,
      ),
      interruptWindowEmbargoDates: pulumi.decodeOptional(
        map['interruptWindowEmbargoDates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      interruptWindowHourOfDay: pulumi.decodeOptional(
        map['interruptWindowHourOfDay'],
        pulumi.decodeNumber,
      ),
      lastHeartbeat: pulumi.decodeOptional(
        map['lastHeartbeat'],
        pulumi.decodeString,
      ),
      lastSeenVersion: pulumi.decodeOptional(
        map['lastSeenVersion'],
        pulumi.decodeString,
      ),
      lastUpdated: pulumi.decodeOptional(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      licenseKey: pulumi.decodeOptional(map['licenseKey'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      timezone: pulumi.decodeOptional(map['timezone'], pulumi.decodeString),
    );
  }
}
