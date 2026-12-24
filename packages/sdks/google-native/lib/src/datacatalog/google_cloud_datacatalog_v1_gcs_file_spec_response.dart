// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_system_timestamps_response.dart';

/// Specification of a single file in Cloud Storage.
class const GoogleCloudDatacatalogV1GcsFileSpecResponse({
  /// Full file path. Example: `gs://bucket_name/a/b.txt`.
  required final pulumi.Input<String> filePath,

  /// Creation, modification, and expiration timestamps of a Cloud Storage file.
  required final pulumi.Input<GoogleCloudDatacatalogV1SystemTimestampsResponse>
  gcsTimestamps,

  /// File size in bytes.
  required final pulumi.Input<String> sizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filePath': filePath,
      'gcsTimestamps':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1SystemTimestampsResponse,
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
        GoogleCloudDatacatalogV1SystemTimestampsResponse.fromMap,
      ),
      sizeBytes: pulumi.decodeInput(map['sizeBytes'], pulumi.decodeString),
    );
  }
}
