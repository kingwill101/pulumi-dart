// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_connector_device.dart';

/// {@template pulumi_index_magic_transit_connector_magic_transit_connector_args_doc}
/// The set of arguments for MagicTransitConnector.
/// {@endtemplate}
/// {@macro pulumi_index_magic_transit_connector_magic_transit_connector_args_doc}
class const MagicTransitConnectorArgs({
  /// Account identifier
  required final pulumi.Input<String> accountId,
  final pulumi.Input<bool?>? activated,
  required final pulumi.Input<MagicTransitConnectorDevice> device,
  final pulumi.Input<double?>? interruptWindowDurationHours,
  final pulumi.Input<double?>? interruptWindowHourOfDay,
  final pulumi.Input<String?>? notes,
  final pulumi.Input<String?>? timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'activated': ?activated,
      'device':
          pulumi.Input.mapInputValue<
            MagicTransitConnectorDevice,
            Map<String, dynamic>
          >(device, (value) => value.toMap()),
      'interruptWindowDurationHours': ?interruptWindowDurationHours,
      'interruptWindowHourOfDay': ?interruptWindowHourOfDay,
      'notes': ?notes,
      'timezone': ?timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      activated: pulumi.decodeOptionalInput(
        map['activated'],
        pulumi.decodeBool,
      ),
      device: pulumi.decodeObjectInput(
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
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
    );
  }
}
