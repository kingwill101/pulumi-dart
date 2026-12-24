// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration_expanded_prefixes_data_export_s3_bucket_destination_encryption_sse_kms.dart';

class const StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportS3BucketDestinationEncryption({
  /// SSE-KMS encryption. See `sseKms` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportS3BucketDestinationEncryptionSseKms?
  >?
  sseKms,

  /// SSE-S3 encryption. An empty configuration block `{}` should be used.
  final pulumi.Input<List<Map<String, dynamic>>?>? sseS3s,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sseKms':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportS3BucketDestinationEncryptionSseKms,
            Map<String, dynamic>
          >(sseKms, (value) => value.toMap()),
      'sseS3s': ?sseS3s,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sseKms: pulumi.decodeOptionalObjectInput(
        map['sseKms'],
        StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportS3BucketDestinationEncryptionSseKms
            .fromMap,
      ),
      sseS3s: pulumi.decodeOptionalInput(
        map['sseS3s'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
    );
  }
}
