// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_encryption_configuration.dart';
import 'table_maintenance_configuration.dart';
import 'table_metadata.dart';

/// {@template pulumi_s3_tables_table_table_args_doc}
/// The set of arguments for Table.
/// {@endtemplate}
/// {@macro pulumi_s3_tables_table_table_args_doc}
class const TableArgs({
  /// Single table bucket encryption configuration object. See `encryptionConfiguration` below.
  final pulumi.Input<TableEncryptionConfiguration?>? encryptionConfiguration,

  /// Format of the table. Must be `ICEBERG`.
  required final pulumi.Input<String> format,

  /// Single table bucket maintenance configuration object. See `maintenanceConfiguration` below.
  final pulumi.Input<TableMaintenanceConfiguration?>? maintenanceConfiguration,

  /// Details about the table metadata. This configuration specifies the metadata format and schema for the table. Currently only supports Iceberg format. See `metadata` below.
  final pulumi.Input<TableMetadata?>? metadata,

  /// Name of the table. Must be between 1 and 255 characters in length. Can consist of lowercase letters, numbers, and underscores, and must begin and end with a lowercase letter or number. A full list of table naming rules can be found in the [S3 Tables documentation](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-naming.html#naming-rules-table).
  final pulumi.Input<String?>? name,

  /// Name of the namespace for this table. Must be between 1 and 255 characters in length. Can consist of lowercase letters, numbers, and underscores, and must begin and end with a lowercase letter or number.
  required final pulumi.Input<String> namespace,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN referencing the Table Bucket that contains this Namespace.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> tableBucketArn,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TableEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'format': format,
      'maintenanceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TableMaintenanceConfiguration,
            Map<String, dynamic>
          >(maintenanceConfiguration, (value) => value.toMap()),
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            TableMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'name': ?name,
      'namespace': namespace,
      'region': ?region,
      'tableBucketArn': tableBucketArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        TableEncryptionConfiguration.fromMap,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      maintenanceConfiguration: pulumi.decodeOptionalObjectInput(
        map['maintenanceConfiguration'],
        TableMaintenanceConfiguration.fromMap,
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        TableMetadata.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableBucketArn: pulumi.decodeInput(
        map['tableBucketArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
