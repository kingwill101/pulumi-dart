// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_metadata_configuration_metadata_configuration_journal_table_configuration_encryption_configuration.dart';
import 'bucket_metadata_configuration_metadata_configuration_journal_table_configuration_record_expiration.dart';

class const BucketMetadataConfigurationMetadataConfigurationJournalTableConfiguration({
  /// Encryption configuration for the journal table. See `encryptionConfiguration` Block for details.
  final pulumi.Input<
    BucketMetadataConfigurationMetadataConfigurationJournalTableConfigurationEncryptionConfiguration?
  >?
  encryptionConfiguration,

  /// Journal table record expiration settings. See `recordExpiration` Block for details.
  required final pulumi.Input<
    BucketMetadataConfigurationMetadataConfigurationJournalTableConfigurationRecordExpiration
  >
  recordExpiration,

  /// Journal table ARN.
  final pulumi.Input<String?>? tableArn,

  /// Journal table name.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketMetadataConfigurationMetadataConfigurationJournalTableConfigurationEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'recordExpiration':
          pulumi.Input.mapInputValue<
            BucketMetadataConfigurationMetadataConfigurationJournalTableConfigurationRecordExpiration,
            Map<String, dynamic>
          >(recordExpiration, (value) => value.toMap()),
      'tableArn': ?tableArn,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        BucketMetadataConfigurationMetadataConfigurationJournalTableConfigurationEncryptionConfiguration
            .fromMap,
      ),
      recordExpiration: pulumi.decodeObjectInput(
        map['recordExpiration'],
        BucketMetadataConfigurationMetadataConfigurationJournalTableConfigurationRecordExpiration
            .fromMap,
      ),
      tableArn: pulumi.decodeOptionalInput(
        map['tableArn'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
