// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_connector_device.dart';

/// Input properties used for looking up and filtering MagicTransitConnector resources.
class const MagicTransitConnectorState({
  /// Account identifier
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<bool?>? activated,
  final pulumi.Input<MagicTransitConnectorDevice?>? device,
  final pulumi.Input<double?>? interruptWindowDurationHours,
  final pulumi.Input<double?>? interruptWindowHourOfDay,

  /// License key for the connector. This is only returned on creation and will not be available in subsequent reads.
  final pulumi.Input<String?>? licenseKey,
  final pulumi.Input<String?>? notes,
  final pulumi.Input<String?>? timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'activated': ?activated,
      'device':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitConnectorDevice,
            Map<String, dynamic>
          >(device, (value) => value.toMap()),
      'interruptWindowDurationHours': ?interruptWindowDurationHours,
      'interruptWindowHourOfDay': ?interruptWindowHourOfDay,
      'licenseKey': ?licenseKey,
      'notes': ?notes,
      'timezone': ?timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      activated: pulumi.decodeOptionalInput(
        map['activated'],
        pulumi.decodeBool,
      ),
      device: pulumi.decodeOptionalObjectInput(
        map['device'],
        MagicTransitConnectorDevice.fromMap,
      ),
      interruptWindowDurationHours: pulumi.decodeOptionalInput(
        map['interruptWindowDurationHours'],
        pulumi.decodeNumber,
      ),
      interruptWindowHourOfDay: pulumi.decodeOptionalInput(
        map['interruptWindowHourOfDay'],
        pulumi.decodeNumber,
      ),
      licenseKey: pulumi.decodeOptionalInput(
        map['licenseKey'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
    );
  }
}
