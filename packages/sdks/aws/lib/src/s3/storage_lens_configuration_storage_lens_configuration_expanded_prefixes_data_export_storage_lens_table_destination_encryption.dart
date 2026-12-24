// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration_expanded_prefixes_data_export_storage_lens_table_destination_encryption_sse_kms.dart';

class const StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportStorageLensTableDestinationEncryption({
  /// SSE-KMS encryption. See `sseKms` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportStorageLensTableDestinationEncryptionSseKms?
  >?
  sseKms,

  /// SSE-S3 encryption. An empty configuration block `{}` should be used.
  final pulumi.Input<List<Map<String, dynamic>>?>? sseS3s,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sseKms':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportStorageLensTableDestinationEncryptionSseKms,
            Map<String, dynamic>
          >(sseKms, (value) => value.toMap()),
      'sseS3s': ?sseS3s,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sseKms: pulumi.decodeOptionalObjectInput(
        map['sseKms'],
        StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportStorageLensTableDestinationEncryptionSseKms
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
