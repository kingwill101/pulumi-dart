// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_encryption_configuration.dart';
import 'table_maintenance_configuration.dart';
import 'table_metadata.dart';

/// Input properties used for looking up and filtering Table resources.
class const TableState({
  /// ARN of the table.
  final pulumi.Input<String?>? arn,

  /// Date and time when the namespace was created.
  final pulumi.Input<String?>? createdAt,

  /// Account ID of the account that created the namespace.
  final pulumi.Input<String?>? createdBy,

  /// Single table bucket encryption configuration object. See `encryptionConfiguration` below.
  final pulumi.Input<TableEncryptionConfiguration?>? encryptionConfiguration,

  /// Format of the table. Must be `ICEBERG`.
  final pulumi.Input<String?>? format,

  /// Single table bucket maintenance configuration object. See `maintenanceConfiguration` below.
  final pulumi.Input<TableMaintenanceConfiguration?>? maintenanceConfiguration,

  /// Details about the table metadata. This configuration specifies the metadata format and schema for the table. Currently only supports Iceberg format. See `metadata` below.
  final pulumi.Input<TableMetadata?>? metadata,

  /// Location of table metadata.
  final pulumi.Input<String?>? metadataLocation,

  /// Date and time when the namespace was last modified.
  final pulumi.Input<String?>? modifiedAt,

  /// Account ID of the account that last modified the namespace.
  final pulumi.Input<String?>? modifiedBy,

  /// Name of the table. Must be between 1 and 255 characters in length. Can consist of lowercase letters, numbers, and underscores, and must begin and end with a lowercase letter or number. A full list of table naming rules can be found in the [S3 Tables documentation](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-naming.html#naming-rules-table).
  final pulumi.Input<String?>? name,

  /// Name of the namespace for this table. Must be between 1 and 255 characters in length. Can consist of lowercase letters, numbers, and underscores, and must begin and end with a lowercase letter or number.
  final pulumi.Input<String?>? namespace,

  /// Account ID of the account that owns the namespace.
  final pulumi.Input<String?>? ownerAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN referencing the Table Bucket that contains this Namespace.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? tableBucketArn,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of the table. One of `customer` or `aws`.
  final pulumi.Input<String?>? type,

  /// Identifier for the current version of table data.
  final pulumi.Input<String?>? versionToken,

  /// S3 URI pointing to the S3 Bucket that contains the table data.
  final pulumi.Input<String?>? warehouseLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TableEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'format': ?format,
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
      'metadataLocation': ?metadataLocation,
      'modifiedAt': ?modifiedAt,
      'modifiedBy': ?modifiedBy,
      'name': ?name,
      'namespace': ?namespace,
      'ownerAccountId': ?ownerAccountId,
      'region': ?region,
      'tableBucketArn': ?tableBucketArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'versionToken': ?versionToken,
      'warehouseLocation': ?warehouseLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        TableEncryptionConfiguration.fromMap,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      maintenanceConfiguration: pulumi.decodeOptionalObjectInput(
        map['maintenanceConfiguration'],
        TableMaintenanceConfiguration.fromMap,
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        TableMetadata.fromMap,
      ),
      metadataLocation: pulumi.decodeOptionalInput(
        map['metadataLocation'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      modifiedBy: pulumi.decodeOptionalInput(
        map['modifiedBy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableBucketArn: pulumi.decodeOptionalInput(
        map['tableBucketArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      versionToken: pulumi.decodeOptionalInput(
        map['versionToken'],
        pulumi.decodeString,
      ),
      warehouseLocation: pulumi.decodeOptionalInput(
        map['warehouseLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
