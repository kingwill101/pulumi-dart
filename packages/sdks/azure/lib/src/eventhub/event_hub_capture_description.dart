// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_hub_capture_description_destination.dart';

class const EventHubCaptureDescription({
  /// A `destination` block as defined below.
  required final pulumi.Input<EventHubCaptureDescriptionDestination>
  destination,

  /// Specifies if the Capture Description is Enabled.
  required final pulumi.Input<bool> enabled,

  /// Specifies the Encoding used for the Capture Description. Possible values are `Avro` and `AvroDeflate`.
  required final pulumi.Input<String> encoding,

  /// Specifies the time interval in seconds at which the capture will happen. Values can be between `60` and `900` seconds. Defaults to `300` seconds.
  final pulumi.Input<int?>? intervalInSeconds,

  /// Specifies the amount of data built up in your EventHub before a Capture Operation occurs. Value should be between `10485760` and `524288000` bytes. Defaults to `314572800` bytes.
  final pulumi.Input<int?>? sizeLimitInBytes,

  /// Specifies if empty files should not be emitted if no events occur during the Capture time window. Defaults to `false`.
  final pulumi.Input<bool?>? skipEmptyArchives,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            EventHubCaptureDescriptionDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'enabled': enabled,
      'encoding': encoding,
      'intervalInSeconds': ?intervalInSeconds,
      'sizeLimitInBytes': ?sizeLimitInBytes,
      'skipEmptyArchives': ?skipEmptyArchives,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        EventHubCaptureDescriptionDestination.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      sizeLimitInBytes: pulumi.decodeOptionalInput(
        map['sizeLimitInBytes'],
        pulumi.decodeInt,
      ),
      skipEmptyArchives: pulumi.decodeOptionalInput(
        map['skipEmptyArchives'],
        pulumi.decodeBool,
      ),
    );
  }
}
