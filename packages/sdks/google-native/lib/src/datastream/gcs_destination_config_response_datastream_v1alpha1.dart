// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_file_format_response_datastream_v1alpha1.dart';

/// Google Cloud Storage destination configuration
class const GcsDestinationConfigResponseDatastreamV1alpha1({
  /// AVRO file format configuration.
  required final pulumi.Input<Map<String, dynamic>> avroFileFormat,

  /// The maximum duration for which new events are added before a file is closed and a new file is created.
  required final pulumi.Input<String> fileRotationInterval,

  /// The maximum file size to be saved in the bucket.
  required final pulumi.Input<int> fileRotationMb,

  /// File format that data should be written in. Deprecated field (b/169501737) - use file_format instead.
  required final pulumi.Input<String> gcsFileFormat,

  /// JSON file format configuration.
  required final pulumi.Input<JsonFileFormatResponseDatastreamV1alpha1>
  jsonFileFormat,

  /// Path inside the Cloud Storage bucket to write data to.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avroFileFormat': avroFileFormat,
      'fileRotationInterval': fileRotationInterval,
      'fileRotationMb': fileRotationMb,
      'gcsFileFormat': gcsFileFormat,
      'jsonFileFormat':
          pulumi.Input.mapInputValue<
            JsonFileFormatResponseDatastreamV1alpha1,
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
      gcsFileFormat: pulumi.decodeInput(
        map['gcsFileFormat'],
        pulumi.decodeString,
      ),
      jsonFileFormat: pulumi.decodeObjectInput(
        map['jsonFileFormat'],
        JsonFileFormatResponseDatastreamV1alpha1.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
