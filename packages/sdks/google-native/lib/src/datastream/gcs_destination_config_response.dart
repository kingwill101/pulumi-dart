// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_file_format_response.dart';

/// Google Cloud Storage destination configuration
class const GcsDestinationConfigResponse({
  /// AVRO file format configuration.
  required final pulumi.Input<Map<String, dynamic>> avroFileFormat,

  /// The maximum duration for which new events are added before a file is closed and a new file is created. Values within the range of 15-60 seconds are allowed.
  required final pulumi.Input<String> fileRotationInterval,

  /// The maximum file size to be saved in the bucket.
  required final pulumi.Input<int> fileRotationMb,

  /// JSON file format configuration.
  required final pulumi.Input<JsonFileFormatResponse> jsonFileFormat,

  /// Path inside the Cloud Storage bucket to write data to.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avroFileFormat': avroFileFormat,
      'fileRotationInterval': fileRotationInterval,
      'fileRotationMb': fileRotationMb,
      'jsonFileFormat':
          pulumi.Input.mapInputValue<
            JsonFileFormatResponse,
            Map<String, dynamic>
          >(jsonFileFormat, (value) => value.toMap()),
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avroFileFormat: pulumi.decodeInput(
        map['avroFileFormat'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      fileRotationInterval: pulumi.decodeInput(
        map['fileRotationInterval'],
        pulumi.decodeString,
      ),
      fileRotationMb: pulumi.decodeInput(
        map['fileRotationMb'],
        pulumi.decodeInt,
      ),
      jsonFileFormat: pulumi.decodeObjectInput(
        map['jsonFileFormat'],
        JsonFileFormatResponse.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
