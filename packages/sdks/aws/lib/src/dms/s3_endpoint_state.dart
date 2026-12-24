// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering S3Endpoint resources.
class const S3EndpointState({
  /// Whether to add column name information to the `.csv` output file. Default is `false`.
  final pulumi.Input<bool?>? addColumnName,

  /// Whether to add padding. Default is `false`. (Ignored for source endpoints.)
  final pulumi.Input<bool?>? addTrailingPaddingCharacter,

  /// S3 object prefix.
  final pulumi.Input<String?>? bucketFolder,

  /// S3 bucket name.
  final pulumi.Input<String?>? bucketName,

  /// Predefined (canned) access control list for objects created in an S3 bucket. Valid values include `none`, `private`, `public-read`, `public-read-write`, `authenticated-read`, `aws-exec-read`, `bucket-owner-read`, and `bucket-owner-full-control`. Default is `none`.
  final pulumi.Input<String?>? cannedAclForObjects,

  /// Whether to write insert and update operations to `.csv` or .parquet output files. Default is `false`.
  final pulumi.Input<bool?>? cdcInsertsAndUpdates,

  /// Whether to write insert operations to `.csv` or .parquet output files. Default is `false`.
  final pulumi.Input<bool?>? cdcInsertsOnly,

  /// Maximum length of the interval, defined in seconds, after which to output a file to Amazon S3. (AWS default is `60`.)
  final pulumi.Input<int?>? cdcMaxBatchInterval,

  /// Minimum file size condition as defined in kilobytes to output a file to Amazon S3. (AWS default is 32000 KB.)
  final pulumi.Input<int?>? cdcMinFileSize,

  /// Folder path of CDC files. If `cdcPath` is set, AWS DMS reads CDC files from this path and replicates the data changes to the target endpoint. Supported in AWS DMS versions 3.4.2 and later. Required for CDC.
  final pulumi.Input<String?>? cdcPath,

  /// ARN for the certificate.
  final pulumi.Input<String?>? certificateArn,

  /// Set to compress target files. Valid values are `GZIP` and `NONE`. Default is `NONE`. (Ignored for source endpoints.)
  final pulumi.Input<String?>? compressionType,

  /// Delimiter used to separate columns in the source files. Default is `,`.
  final pulumi.Input<String?>? csvDelimiter,

  /// Only applies if output files for a CDC load are written in `.csv` format. If `useCsvNoSupValue` is set to `true`, string to use for all columns not included in the supplemental log. If you do not specify a string value, DMS uses the null value for these columns regardless of `useCsvNoSupValue`. (Ignored for source endpoints.)
  final pulumi.Input<String?>? csvNoSupValue,

  /// String to as null when writing to the target. (AWS default is `NULL`.)
  final pulumi.Input<String?>? csvNullValue,

  /// Delimiter used to separate rows in the source files. Default is newline (_i.e._, `\n`).
  final pulumi.Input<String?>? csvRowDelimiter,

  /// Output format for the files that AWS DMS uses to create S3 objects. Valid values are `csv` and `parquet`.  (Ignored for source endpoints -- only `csv` is valid.)
  final pulumi.Input<String?>? dataFormat,

  /// Size of one data page in bytes. (AWS default is 1 MiB, _i.e._, `1048576`.)
  final pulumi.Input<int?>? dataPageSize,

  /// Date separating delimiter to use during folder partitioning. Valid values are `SLASH`, `UNDERSCORE`, `DASH`, and `NONE`. (AWS default is `SLASH`.) (Ignored for source endpoints.)
  final pulumi.Input<String?>? datePartitionDelimiter,

  /// Partition S3 bucket folders based on transaction commit dates. Default is `false`. (Ignored for source endpoints.)
  final pulumi.Input<bool?>? datePartitionEnabled,

  /// Date format to use during folder partitioning. Use this parameter when `datePartitionEnabled` is set to true. Valid values are `YYYYMMDD`, `YYYYMMDDHH`, `YYYYMM`, `MMYYYYDD`, and `DDMMYYYY`. (AWS default is `YYYYMMDD`.) (Ignored for source endpoints.)
  final pulumi.Input<String?>? datePartitionSequence,

  /// Convert the current UTC time to a timezone. The conversion occurs when a date partition folder is created and a CDC filename is generated. The timezone format is Area/Location (_e.g._, `Europe/Paris`). Use this when `datePartitionEnabled` is `true`. (Ignored for source endpoints.)
  final pulumi.Input<String?>? datePartitionTimezone,

  /// Undocumented argument for use as directed by AWS Support.
  final pulumi.Input<bool?>? detachTargetOnLobLookupFailureParquet,

  /// Maximum size in bytes of an encoded dictionary page of a column. (AWS default is 1 MiB, _i.e._, `1048576`.)
  final pulumi.Input<int?>? dictPageSizeLimit,

  /// Whether to enable statistics for Parquet pages and row groups. Default is `true`.
  final pulumi.Input<bool?>? enableStatistics,

  /// Type of encoding to use. Value values are `rle-dictionary`, `plain`, and `plain-dictionary`. (AWS default is `rle-dictionary`.)
  final pulumi.Input<String?>? encodingType,

  /// Server-side encryption mode that you want to encrypt your `.csv` or .parquet object files copied to S3. Valid values are `SSE_S3` and `SSE_KMS`. (AWS default is `SSE_S3`.) (Ignored for source endpoints -- only `SSE_S3` is valid.)
  final pulumi.Input<String?>? encryptionMode,

  /// ARN for the endpoint.
  final pulumi.Input<String?>? endpointArn,

  /// Database endpoint identifier. Identifiers must contain from 1 to 255 alphanumeric characters or hyphens, begin with a letter, contain only ASCII letters, digits, and hyphens, not end with a hyphen, and not contain two consecutive hyphens.
  final pulumi.Input<String?>? endpointId,

  /// Type of endpoint. Valid values are `source`, `target`.
  final pulumi.Input<String?>? endpointType,

  /// Expanded name for the engine name.
  final pulumi.Input<String?>? engineDisplayName,

  /// Bucket owner to prevent sniping. Value is an AWS account ID.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Can be used for cross-account validation. Use it in another account with `aws.dms.S3Endpoint` to create the endpoint cross-account.
  final pulumi.Input<String?>? externalId,

  /// JSON document that describes how AWS DMS should interpret the data. Required for `source` endpoints.
  final pulumi.Input<String?>? externalTableDefinition,

  /// Whether to integrate AWS Glue Data Catalog with an Amazon S3 target. See [Using AWS Glue Data Catalog with an Amazon S3 target for AWS DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.GlueCatalog) for more information. Default is `false`.
  final pulumi.Input<bool?>? glueCatalogGeneration,

  /// When this value is set to `1`, DMS ignores the first row header in a `.csv` file. (AWS default is `0`.)
  final pulumi.Input<int?>? ignoreHeaderRows,

  /// Whether to enable a full load to write INSERT operations to the `.csv` output files only to indicate how the rows were added to the source database. Default is `false`.
  final pulumi.Input<bool?>? includeOpForFullLoad,

  /// ARN for the KMS key that will be used to encrypt the connection parameters. If you do not specify a value for `kmsKeyArn`, then AWS DMS will use your default encryption key. AWS KMS creates the default encryption key for your AWS account. Your AWS account has a different default encryption key for each AWS region.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Maximum size (in KB) of any `.csv` file to be created while migrating to an S3 target during full load. Valid values are from `1` to `1048576`. (AWS default is 1 GB, _i.e._, `1048576`.)
  final pulumi.Input<int?>? maxFileSize,

  /// Specifies the precision of any TIMESTAMP column values written to an S3 object file in .parquet format. Default is `false`. (Ignored for source endpoints.)
  final pulumi.Input<bool?>? parquetTimestampInMillisecond,

  /// Version of the .parquet file format. Valid values are `parquet-1-0` and `parquet-2-0`. (AWS default is `parquet-1-0`.) (Ignored for source endpoints.)
  final pulumi.Input<String?>? parquetVersion,

  /// Whether DMS saves the transaction order for a CDC load on the S3 target specified by `cdcPath`. Default is `false`. (Ignored for source endpoints.)
  final pulumi.Input<bool?>? preserveTransactions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// For an S3 source, whether each leading double quotation mark has to be followed by an ending double quotation mark. Default is `true`.
  final pulumi.Input<bool?>? rfc4180,

  /// Number of rows in a row group. (AWS default is `10000`.)
  final pulumi.Input<int?>? rowGroupLength,

  /// When `encryptionMode` is `SSE_KMS`, ARN for the AWS KMS key. (Ignored for source endpoints -- only `SSE_S3` `encryptionMode` is valid.)
  final pulumi.Input<String?>? serverSideEncryptionKmsKeyId,

  /// ARN of the IAM role with permissions to the S3 Bucket.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? serviceAccessRoleArn,

  /// SSL mode to use for the connection. Valid values are `none`, `require`, `verify-ca`, `verify-full`. (AWS default is `none`.)
  final pulumi.Input<String?>? sslMode,

  /// Status of the endpoint.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Column to add with timestamp information to the endpoint data for an Amazon S3 target.
  final pulumi.Input<String?>? timestampColumnName,

  /// Whether to use `csvNoSupValue` for columns not included in the supplemental log. (Ignored for source endpoints.)
  final pulumi.Input<bool?>? useCsvNoSupValue,

  /// When set to `true`, uses the task start time as the timestamp column value instead of the time data is written to target. For full load, when set to `true`, each row of the timestamp column contains the task start time. For CDC loads, each row of the timestamp column contains the transaction commit time.When set to false, the full load timestamp in the timestamp column increments with the time data arrives at the target. Default is `false`.
  final pulumi.Input<bool?>? useTaskStartTimeForFullLoadTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addColumnName': ?addColumnName,
      'addTrailingPaddingCharacter': ?addTrailingPaddingCharacter,
      'bucketFolder': ?bucketFolder,
      'bucketName': ?bucketName,
      'cannedAclForObjects': ?cannedAclForObjects,
      'cdcInsertsAndUpdates': ?cdcInsertsAndUpdates,
      'cdcInsertsOnly': ?cdcInsertsOnly,
      'cdcMaxBatchInterval': ?cdcMaxBatchInterval,
      'cdcMinFileSize': ?cdcMinFileSize,
      'cdcPath': ?cdcPath,
      'certificateArn': ?certificateArn,
      'compressionType': ?compressionType,
      'csvDelimiter': ?csvDelimiter,
      'csvNoSupValue': ?csvNoSupValue,
      'csvNullValue': ?csvNullValue,
      'csvRowDelimiter': ?csvRowDelimiter,
      'dataFormat': ?dataFormat,
      'dataPageSize': ?dataPageSize,
      'datePartitionDelimiter': ?datePartitionDelimiter,
      'datePartitionEnabled': ?datePartitionEnabled,
      'datePartitionSequence': ?datePartitionSequence,
      'datePartitionTimezone': ?datePartitionTimezone,
      'detachTargetOnLobLookupFailureParquet':
          ?detachTargetOnLobLookupFailureParquet,
      'dictPageSizeLimit': ?dictPageSizeLimit,
      'enableStatistics': ?enableStatistics,
      'encodingType': ?encodingType,
      'encryptionMode': ?encryptionMode,
      'endpointArn': ?endpointArn,
      'endpointId': ?endpointId,
      'endpointType': ?endpointType,
      'engineDisplayName': ?engineDisplayName,
      'expectedBucketOwner': ?expectedBucketOwner,
      'externalId': ?externalId,
      'externalTableDefinition': ?externalTableDefinition,
      'glueCatalogGeneration': ?glueCatalogGeneration,
      'ignoreHeaderRows': ?ignoreHeaderRows,
      'includeOpForFullLoad': ?includeOpForFullLoad,
      'kmsKeyArn': ?kmsKeyArn,
      'maxFileSize': ?maxFileSize,
      'parquetTimestampInMillisecond': ?parquetTimestampInMillisecond,
      'parquetVersion': ?parquetVersion,
      'preserveTransactions': ?preserveTransactions,
      'region': ?region,
      'rfc4180': ?rfc4180,
      'rowGroupLength': ?rowGroupLength,
      'serverSideEncryptionKmsKeyId': ?serverSideEncryptionKmsKeyId,
      'serviceAccessRoleArn': ?serviceAccessRoleArn,
      'sslMode': ?sslMode,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timestampColumnName': ?timestampColumnName,
      'useCsvNoSupValue': ?useCsvNoSupValue,
      'useTaskStartTimeForFullLoadTimestamp':
          ?useTaskStartTimeForFullLoadTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addColumnName: pulumi.decodeOptionalInput(
        map['addColumnName'],
        pulumi.decodeBool,
      ),
      addTrailingPaddingCharacter: pulumi.decodeOptionalInput(
        map['addTrailingPaddingCharacter'],
        pulumi.decodeBool,
      ),
      bucketFolder: pulumi.decodeOptionalInput(
        map['bucketFolder'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      cannedAclForObjects: pulumi.decodeOptionalInput(
        map['cannedAclForObjects'],
        pulumi.decodeString,
      ),
      cdcInsertsAndUpdates: pulumi.decodeOptionalInput(
        map['cdcInsertsAndUpdates'],
        pulumi.decodeBool,
      ),
      cdcInsertsOnly: pulumi.decodeOptionalInput(
        map['cdcInsertsOnly'],
        pulumi.decodeBool,
      ),
      cdcMaxBatchInterval: pulumi.decodeOptionalInput(
        map['cdcMaxBatchInterval'],
        pulumi.decodeInt,
      ),
      cdcMinFileSize: pulumi.decodeOptionalInput(
        map['cdcMinFileSize'],
        pulumi.decodeInt,
      ),
      cdcPath: pulumi.decodeOptionalInput(map['cdcPath'], pulumi.decodeString),
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      compressionType: pulumi.decodeOptionalInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      csvDelimiter: pulumi.decodeOptionalInput(
        map['csvDelimiter'],
        pulumi.decodeString,
      ),
      csvNoSupValue: pulumi.decodeOptionalInput(
        map['csvNoSupValue'],
        pulumi.decodeString,
      ),
      csvNullValue: pulumi.decodeOptionalInput(
        map['csvNullValue'],
        pulumi.decodeString,
      ),
      csvRowDelimiter: pulumi.decodeOptionalInput(
        map['csvRowDelimiter'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeOptionalInput(
        map['dataFormat'],
        pulumi.decodeString,
      ),
      dataPageSize: pulumi.decodeOptionalInput(
        map['dataPageSize'],
        pulumi.decodeInt,
      ),
      datePartitionDelimiter: pulumi.decodeOptionalInput(
        map['datePartitionDelimiter'],
        pulumi.decodeString,
      ),
      datePartitionEnabled: pulumi.decodeOptionalInput(
        map['datePartitionEnabled'],
        pulumi.decodeBool,
      ),
      datePartitionSequence: pulumi.decodeOptionalInput(
        map['datePartitionSequence'],
        pulumi.decodeString,
      ),
      datePartitionTimezone: pulumi.decodeOptionalInput(
        map['datePartitionTimezone'],
        pulumi.decodeString,
      ),
      detachTargetOnLobLookupFailureParquet: pulumi.decodeOptionalInput(
        map['detachTargetOnLobLookupFailureParquet'],
        pulumi.decodeBool,
      ),
      dictPageSizeLimit: pulumi.decodeOptionalInput(
        map['dictPageSizeLimit'],
        pulumi.decodeInt,
      ),
      enableStatistics: pulumi.decodeOptionalInput(
        map['enableStatistics'],
        pulumi.decodeBool,
      ),
      encodingType: pulumi.decodeOptionalInput(
        map['encodingType'],
        pulumi.decodeString,
      ),
      encryptionMode: pulumi.decodeOptionalInput(
        map['encryptionMode'],
        pulumi.decodeString,
      ),
      endpointArn: pulumi.decodeOptionalInput(
        map['endpointArn'],
        pulumi.decodeString,
      ),
      endpointId: pulumi.decodeOptionalInput(
        map['endpointId'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      engineDisplayName: pulumi.decodeOptionalInput(
        map['engineDisplayName'],
        pulumi.decodeString,
      ),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      externalTableDefinition: pulumi.decodeOptionalInput(
        map['externalTableDefinition'],
        pulumi.decodeString,
      ),
      glueCatalogGeneration: pulumi.decodeOptionalInput(
        map['glueCatalogGeneration'],
        pulumi.decodeBool,
      ),
      ignoreHeaderRows: pulumi.decodeOptionalInput(
        map['ignoreHeaderRows'],
        pulumi.decodeInt,
      ),
      includeOpForFullLoad: pulumi.decodeOptionalInput(
        map['includeOpForFullLoad'],
        pulumi.decodeBool,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      maxFileSize: pulumi.decodeOptionalInput(
        map['maxFileSize'],
        pulumi.decodeInt,
      ),
      parquetTimestampInMillisecond: pulumi.decodeOptionalInput(
        map['parquetTimestampInMillisecond'],
        pulumi.decodeBool,
      ),
      parquetVersion: pulumi.decodeOptionalInput(
        map['parquetVersion'],
        pulumi.decodeString,
      ),
      preserveTransactions: pulumi.decodeOptionalInput(
        map['preserveTransactions'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rfc4180: pulumi.decodeOptionalInput(map['rfc4180'], pulumi.decodeBool),
      rowGroupLength: pulumi.decodeOptionalInput(
        map['rowGroupLength'],
        pulumi.decodeInt,
      ),
      serverSideEncryptionKmsKeyId: pulumi.decodeOptionalInput(
        map['serverSideEncryptionKmsKeyId'],
        pulumi.decodeString,
      ),
      serviceAccessRoleArn: pulumi.decodeOptionalInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timestampColumnName: pulumi.decodeOptionalInput(
        map['timestampColumnName'],
        pulumi.decodeString,
      ),
      useCsvNoSupValue: pulumi.decodeOptionalInput(
        map['useCsvNoSupValue'],
        pulumi.decodeBool,
      ),
      useTaskStartTimeForFullLoadTimestamp: pulumi.decodeOptionalInput(
        map['useTaskStartTimeForFullLoadTimestamp'],
        pulumi.decodeBool,
      ),
    );
  }
}
