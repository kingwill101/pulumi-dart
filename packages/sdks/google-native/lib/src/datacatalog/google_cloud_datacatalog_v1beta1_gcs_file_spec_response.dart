// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1beta1_system_timestamps_response.dart';

/// Specifications of a single file in Cloud Storage.
class const GoogleCloudDatacatalogV1beta1GcsFileSpecResponse({
  /// The full file path. Example: `gs://bucket_name/a/b.txt`.
  required final pulumi.Input<String> filePath,

  /// Timestamps about the Cloud Storage file.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1beta1SystemTimestampsResponse
  >
  gcsTimestamps,

  /// The size of the file, in bytes.
  required final pulumi.Input<String> sizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filePath': filePath,
      'gcsTimestamps':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1beta1SystemTimestampsResponse,
            Map<String, dynamic>
          >(gcsTimestamps, (value) => value.toMap()),
      'sizeBytes': sizeBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePath: pulumi.decodeInput(map['filePath'], pulumi.decodeString),
      gcsTimestamps: pulumi.decodeObjectInput(
        map['gcsTimestamps'],
        GoogleCloudDatacatalogV1beta1SystemTimestampsResponse.fromMap,
      ),
      sizeBytes: pulumi.decodeInput(map['sizeBytes'], pulumi.decodeString),
    );
  }
}
