// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcs_destination_config_gcs_file_format.dart';
import 'json_file_format_datastream_v1alpha1.dart';

/// Google Cloud Storage destination configuration
class const GcsDestinationConfigDatastreamV1alpha1({
  /// AVRO file format configuration.
  final pulumi.Input<Map<String, dynamic>?>? avroFileFormat,

  /// The maximum duration for which new events are added before a file is closed and a new file is created.
  final pulumi.Input<String?>? fileRotationInterval,

  /// The maximum file size to be saved in the bucket.
  final pulumi.Input<int?>? fileRotationMb,

  /// File format that data should be written in. Deprecated field (b/169501737) - use file_format instead.
  final pulumi.Input<GcsDestinationConfigGcsFileFormat?>? gcsFileFormat,

  /// JSON file format configuration.
  final pulumi.Input<JsonFileFormatDatastreamV1alpha1?>? jsonFileFormat,

  /// Path inside the Cloud Storage bucket to write data to.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avroFileFormat': ?avroFileFormat,
      'fileRotationInterval': ?fileRotationInterval,
      'fileRotationMb': ?fileRotationMb,
      'gcsFileFormat':
          ?pulumi.Input.mapOptionalInputValue<
            GcsDestinationConfigGcsFileFormat,
            String
          >(gcsFileFormat, (value) => value.wireValue),
      'jsonFileFormat':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFileFormatDatastreamV1alpha1,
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
      gcsFileFormat: pulumi.decodeEnumOptionalInput(
        map['gcsFileFormat'],
        GcsDestinationConfigGcsFileFormat.fromValue,
      ),
      jsonFileFormat: pulumi.decodeOptionalObjectInput(
        map['jsonFileFormat'],
        JsonFileFormatDatastreamV1alpha1.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
