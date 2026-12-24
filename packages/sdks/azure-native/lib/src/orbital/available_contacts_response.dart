// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'available_contacts_response_spacecraft.dart';

/// Customer retrieves list of Available Contacts for a spacecraft resource. Later, one of the available contact can be selected to create a contact.
class const AvailableContactsResponse({
  /// Azimuth of the antenna at the end of the contact in decimal degrees.
  required final pulumi.Input<double> endAzimuthDegrees,

  /// Spacecraft elevation above the horizon at contact end.
  required final pulumi.Input<double> endElevationDegrees,

  /// Name of Azure Ground Station.
  required final pulumi.Input<String> groundStationName,

  /// Maximum elevation of the antenna during the contact in decimal degrees.
  required final pulumi.Input<double> maximumElevationDegrees,

  /// Time to lost receiving a signal (ISO 8601 UTC standard).
  required final pulumi.Input<String> rxEndTime,

  /// Earliest time to receive a signal (ISO 8601 UTC standard).
  required final pulumi.Input<String> rxStartTime,

  /// The reference to the spacecraft resource.
  final pulumi.Input<AvailableContactsResponseSpacecraft?>? spacecraft,

  /// Azimuth of the antenna at the start of the contact in decimal degrees.
  required final pulumi.Input<double> startAzimuthDegrees,

  /// Spacecraft elevation above the horizon at contact start.
  required final pulumi.Input<double> startElevationDegrees,

  /// Time at which antenna transmit will be disabled (ISO 8601 UTC standard).
  required final pulumi.Input<String> txEndTime,

  /// Time at which antenna transmit will be enabled (ISO 8601 UTC standard).
  required final pulumi.Input<String> txStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endAzimuthDegrees': endAzimuthDegrees,
      'endElevationDegrees': endElevationDegrees,
      'groundStationName': groundStationName,
      'maximumElevationDegrees': maximumElevationDegrees,
      'rxEndTime': rxEndTime,
      'rxStartTime': rxStartTime,
      'spacecraft':
          ?pulumi.Input.mapOptionalInputValue<
            AvailableContactsResponseSpacecraft,
            Map<String, dynamic>
          >(spacecraft, (value) => value.toMap()),
      'startAzimuthDegrees': startAzimuthDegrees,
      'startElevationDegrees': startElevationDegrees,
      'txEndTime': txEndTime,
      'txStartTime': txStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endAzimuthDegrees: pulumi.decodeInput(
        map['endAzimuthDegrees'],
        pulumi.decodeNumber,
      ),
      endElevationDegrees: pulumi.decodeInput(
        map['endElevationDegrees'],
        pulumi.decodeNumber,
      ),
      groundStationName: pulumi.decodeInput(
        map['groundStationName'],
        pulumi.decodeString,
      ),
      maximumElevationDegrees: pulumi.decodeInput(
        map['maximumElevationDegrees'],
        pulumi.decodeNumber,
      ),
      rxEndTime: pulumi.decodeInput(map['rxEndTime'], pulumi.decodeString),
      rxStartTime: pulumi.decodeInput(map['rxStartTime'], pulumi.decodeString),
      spacecraft: pulumi.decodeOptionalObjectInput(
        map['spacecraft'],
        AvailableContactsResponseSpacecraft.fromMap,
      ),
      startAzimuthDegrees: pulumi.decodeInput(
        map['startAzimuthDegrees'],
        pulumi.decodeNumber,
      ),
      startElevationDegrees: pulumi.decodeInput(
        map['startElevationDegrees'],
        pulumi.decodeNumber,
      ),
      txEndTime: pulumi.decodeInput(map['txEndTime'], pulumi.decodeString),
      txStartTime: pulumi.decodeInput(map['txStartTime'], pulumi.decodeString),
    );
  }
}
