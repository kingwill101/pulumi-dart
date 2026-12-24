// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_metadata_configuration_metadata_configuration_inventory_table_configuration_encryption_configuration.dart';

class const BucketMetadataConfigurationMetadataConfigurationInventoryTableConfiguration({
  /// Configuration state of the inventory table, indicating whether the inventory table is enabled or disabled. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> configurationState,

  /// Encryption configuration for the inventory table. See `encryptionConfiguration` Block for details.
  final pulumi.Input<
    BucketMetadataConfigurationMetadataConfigurationInventoryTableConfigurationEncryptionConfiguration?
  >?
  encryptionConfiguration,

  /// Journal table ARN.
  final pulumi.Input<String?>? tableArn,

  /// Journal table name.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationState': configurationState,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketMetadataConfigurationMetadataConfigurationInventoryTableConfigurationEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'tableArn': ?tableArn,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationState: pulumi.decodeInput(
        map['configurationState'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        BucketMetadataConfigurationMetadataConfigurationInventoryTableConfigurationEncryptionConfiguration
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
