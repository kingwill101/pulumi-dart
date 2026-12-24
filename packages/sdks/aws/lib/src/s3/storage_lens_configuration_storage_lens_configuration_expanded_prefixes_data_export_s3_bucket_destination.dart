// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_storage_lens_configuration_expanded_prefixes_data_export_s3_bucket_destination_encryption.dart';

class const StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportS3BucketDestination({
  /// Account ID of the owner of the S3 Storage Lens metrics export bucket.
  required final pulumi.Input<String> accountId,

  /// ARN of the bucket.
  required final pulumi.Input<String> arn,

  /// Encryption of the metrics exports in this bucket. See `encryption` below for more details.
  final pulumi.Input<
    StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportS3BucketDestinationEncryption?
  >?
  encryption,

  /// Export format. Valid values: `CSV`, `Parquet`.
  required final pulumi.Input<String> format,

  /// Schema version of the export file. Valid values: `V_1`.
  required final pulumi.Input<String> outputSchemaVersion,

  /// Prefix of the destination bucket where the metrics export will be delivered.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'arn': arn,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportS3BucketDestinationEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'format': format,
      'outputSchemaVersion': outputSchemaVersion,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        StorageLensConfigurationStorageLensConfigurationExpandedPrefixesDataExportS3BucketDestinationEncryption
            .fromMap,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      outputSchemaVersion: pulumi.decodeInput(
        map['outputSchemaVersion'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
