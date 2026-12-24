// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_metadata_configuration_metadata_configuration_destination.dart';
import 'bucket_metadata_configuration_metadata_configuration_inventory_table_configuration.dart';
import 'bucket_metadata_configuration_metadata_configuration_journal_table_configuration.dart';

class const BucketMetadataConfigurationMetadataConfiguration({
  /// Destination information for the S3 Metadata configuration. See `destination` Block for details.
  final pulumi.Input<
    List<BucketMetadataConfigurationMetadataConfigurationDestination>?
  >?
  destinations,

  /// Inventory table configuration. See `inventoryTableConfiguration` Block for details.
  required final pulumi.Input<
    BucketMetadataConfigurationMetadataConfigurationInventoryTableConfiguration
  >
  inventoryTableConfiguration,

  /// Journal table configuration. See `journalTableConfiguration` Block for details.
  required final pulumi.Input<
    BucketMetadataConfigurationMetadataConfigurationJournalTableConfiguration
  >
  journalTableConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketMetadataConfigurationMetadataConfigurationDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  BucketMetadataConfigurationMetadataConfigurationDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inventoryTableConfiguration':
          pulumi.Input.mapInputValue<
            BucketMetadataConfigurationMetadataConfigurationInventoryTableConfiguration,
            Map<String, dynamic>
          >(inventoryTableConfiguration, (value) => value.toMap()),
      'journalTableConfiguration':
          pulumi.Input.mapInputValue<
            BucketMetadataConfigurationMetadataConfigurationJournalTableConfiguration,
            Map<String, dynamic>
          >(journalTableConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketMetadataConfigurationMetadataConfigurationDestination.fromMap,
        ),
      ),
      inventoryTableConfiguration: pulumi.decodeObjectInput(
        map['inventoryTableConfiguration'],
        BucketMetadataConfigurationMetadataConfigurationInventoryTableConfiguration
            .fromMap,
      ),
      journalTableConfiguration: pulumi.decodeObjectInput(
        map['journalTableConfiguration'],
        BucketMetadataConfigurationMetadataConfigurationJournalTableConfiguration
            .fromMap,
      ),
    );
  }
}
