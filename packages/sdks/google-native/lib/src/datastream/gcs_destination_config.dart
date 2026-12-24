// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_file_format.dart';

/// Google Cloud Storage destination configuration
class const GcsDestinationConfig({
  /// AVRO file format configuration.
  final pulumi.Input<Map<String, dynamic>?>? avroFileFormat,

  /// The maximum duration for which new events are added before a file is closed and a new file is created. Values within the range of 15-60 seconds are allowed.
  final pulumi.Input<String?>? fileRotationInterval,

  /// The maximum file size to be saved in the bucket.
  final pulumi.Input<int?>? fileRotationMb,

  /// JSON file format configuration.
  final pulumi.Input<JsonFileFormat?>? jsonFileFormat,

  /// Path inside the Cloud Storage bucket to write data to.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avroFileFormat': ?avroFileFormat,
      'fileRotationInterval': ?fileRotationInterval,
      'fileRotationMb': ?fileRotationMb,
      'jsonFileFormat':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFileFormat,
            Map<String, dynamic>
          >(jsonFileFormat, (value) => value.toMap()),
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avroFileFormat: pulumi.decodeOptionalInput(
        map['avroFileFormat'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      fileRotationInterval: pulumi.decodeOptionalInput(
        map['fileRotationInterval'],
        pulumi.decodeString,
      ),
      fileRotationMb: pulumi.decodeOptionalInput(
        map['fileRotationMb'],
        pulumi.decodeInt,
      ),
      jsonFileFormat: pulumi.decodeOptionalObjectInput(
        map['jsonFileFormat'],
        JsonFileFormat.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
