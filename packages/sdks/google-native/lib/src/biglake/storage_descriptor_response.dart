// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ser_de_info_response.dart';

/// Stores physical storage information of the data.
class const StorageDescriptorResponse({
  /// The fully qualified Java class name of the input format.
  required final pulumi.Input<String> inputFormat,

  /// Cloud Storage folder URI where the table data is stored, starting with "gs://".
  required final pulumi.Input<String> locationUri,

  /// The fully qualified Java class name of the output format.
  required final pulumi.Input<String> outputFormat,

  /// Serializer and deserializer information.
  required final pulumi.Input<SerDeInfoResponse> serdeInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputFormat': inputFormat,
      'locationUri': locationUri,
      'outputFormat': outputFormat,
      'serdeInfo':
          pulumi.Input.mapInputValue<SerDeInfoResponse, Map<String, dynamic>>(
            serdeInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputFormat: pulumi.decodeInput(map['inputFormat'], pulumi.decodeString),
      locationUri: pulumi.decodeInput(map['locationUri'], pulumi.decodeString),
      outputFormat: pulumi.decodeInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      serdeInfo: pulumi.decodeObjectInput(
        map['serdeInfo'],
        SerDeInfoResponse.fromMap,
      ),
    );
  }
}
