// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_iceberg_destination_catalog.dart';
import 'channel_iceberg_destination_dead_letter_queue_s3.dart';
import 'channel_iceberg_destination_destination_table.dart';
import 'channel_iceberg_destination_schema_evolution.dart';
import 'channel_iceberg_destination_table_creation.dart';

class const ChannelIcebergDestination({
  /// Whether the destination is append-only. Must be `true`; updates and deletes are not supported.
  required final pulumi.Input<bool> appendOnly,

  /// AWS Glue Data Catalog and S3 Tables warehouse used by the destination. See `catalog` Block below.
  final pulumi.Input<ChannelIcebergDestinationCatalog?>? catalog,

  /// Compression codec for Iceberg table data files. Defaults to `ZSTD`.
  final pulumi.Input<String?>? compressionType,

  /// Maximum time, in seconds, that records buffer in MSK before being flushed to the destination. Valid values are between `300` and `900`. Defaults to `600`. Can be updated in place without recreating the channel.
  final pulumi.Input<int?>? dataFreshnessInSeconds,

  /// Amazon S3 bucket and prefix where MSK writes records that fail to deliver. See `deadLetterQueueS3` Block below.
  required final pulumi.Input<ChannelIcebergDestinationDeadLetterQueueS3>
  deadLetterQueueS3,

  /// Destination Iceberg table. See `destinationTable` Block below.
  required final pulumi.Input<ChannelIcebergDestinationDestinationTable>
  destinationTable,

  /// Configuration controlling whether the destination table's schema is evolved to match incoming records. See `schemaEvolution` Block below.
  required final pulumi.Input<ChannelIcebergDestinationSchemaEvolution>
  schemaEvolution,

  /// ARN of the IAM role that MSK assumes to access the destination table, the AWS Glue Data Catalog, and the dead-letter Amazon S3 bucket.
  required final pulumi.Input<String> serviceExecutionRoleArn,

  /// Configuration controlling whether MSK creates the destination table if it does not already exist. See `tableCreation` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<ChannelIcebergDestinationTableCreation>
  tableCreation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appendOnly': appendOnly,
      'catalog':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelIcebergDestinationCatalog,
            Map<String, dynamic>
          >(catalog, (value) => value.toMap()),
      'compressionType': ?compressionType,
      'dataFreshnessInSeconds': ?dataFreshnessInSeconds,
      'deadLetterQueueS3':
          pulumi.Input.mapInputValue<
            ChannelIcebergDestinationDeadLetterQueueS3,
            Map<String, dynamic>
          >(deadLetterQueueS3, (value) => value.toMap()),
      'destinationTable':
          pulumi.Input.mapInputValue<
            ChannelIcebergDestinationDestinationTable,
            Map<String, dynamic>
          >(destinationTable, (value) => value.toMap()),
      'schemaEvolution':
          pulumi.Input.mapInputValue<
            ChannelIcebergDestinationSchemaEvolution,
            Map<String, dynamic>
          >(schemaEvolution, (value) => value.toMap()),
      'serviceExecutionRoleArn': serviceExecutionRoleArn,
      'tableCreation':
          pulumi.Input.mapInputValue<
            ChannelIcebergDestinationTableCreation,
            Map<String, dynamic>
          >(tableCreation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendOnly: pulumi.decodeInput(map['appendOnly'], pulumi.decodeBool),
      catalog: pulumi.decodeOptionalObjectInput(
        map['catalog'],
        ChannelIcebergDestinationCatalog.fromMap,
      ),
      compressionType: pulumi.decodeOptionalInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      dataFreshnessInSeconds: pulumi.decodeOptionalInput(
        map['dataFreshnessInSeconds'],
        pulumi.decodeInt,
      ),
      deadLetterQueueS3: pulumi.decodeObjectInput(
        map['deadLetterQueueS3'],
        ChannelIcebergDestinationDeadLetterQueueS3.fromMap,
      ),
      destinationTable: pulumi.decodeObjectInput(
        map['destinationTable'],
        ChannelIcebergDestinationDestinationTable.fromMap,
      ),
      schemaEvolution: pulumi.decodeObjectInput(
        map['schemaEvolution'],
        ChannelIcebergDestinationSchemaEvolution.fromMap,
      ),
      serviceExecutionRoleArn: pulumi.decodeInput(
        map['serviceExecutionRoleArn'],
        pulumi.decodeString,
      ),
      tableCreation: pulumi.decodeObjectInput(
        map['tableCreation'],
        ChannelIcebergDestinationTableCreation.fromMap,
      ),
    );
  }
}
