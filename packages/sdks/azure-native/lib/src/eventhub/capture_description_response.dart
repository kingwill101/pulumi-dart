// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination_response.dart';

/// Properties to configure capture description for eventhub
class const CaptureDescriptionResponse({
  /// Properties of Destination where capture will be stored. (Storage Account, Blob Names)
  final pulumi.Input<DestinationResponse?>? destination,

  /// A value that indicates whether capture description is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Enumerates the possible values for the encoding format of capture description. Note: 'AvroDeflate' will be deprecated in New API Version
  final pulumi.Input<String?>? encoding,

  /// The time window allows you to set the frequency with which the capture to Azure Blobs will happen, value should between 60 to 900 seconds
  final pulumi.Input<int?>? intervalInSeconds,

  /// The size window defines the amount of data built up in your Event Hub before an capture operation, value should be between 10485760 to 524288000 bytes
  final pulumi.Input<int?>? sizeLimitInBytes,

  /// A value that indicates whether to Skip Empty Archives
  final pulumi.Input<bool?>? skipEmptyArchives,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            DestinationResponse,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'enabled': ?enabled,
      'encoding': ?encoding,
      'intervalInSeconds': ?intervalInSeconds,
      'sizeLimitInBytes': ?sizeLimitInBytes,
      'skipEmptyArchives': ?skipEmptyArchives,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        DestinationResponse.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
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
