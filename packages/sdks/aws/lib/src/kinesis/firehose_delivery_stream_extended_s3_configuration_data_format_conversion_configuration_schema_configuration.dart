// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationSchemaConfiguration({
  /// ID of the AWS Glue Data Catalog. If you don't supply this, the AWS account ID is used by default.
  final pulumi.Input<String?>? catalogId,

  /// Name of the AWS Glue database that contains the schema for the output data.
  required final pulumi.Input<String> databaseName,

  /// If you don't specify an AWS Region, the default is the current region.
  final pulumi.Input<String?>? region,

  /// Role that Kinesis Data Firehose can use to access AWS Glue. This role must be in the same account you use for Kinesis Data Firehose. Cross-account roles aren't allowed.
  required final pulumi.Input<String> roleArn,

  /// AWS Glue table that contains the column information that constitutes your data schema.
  required final pulumi.Input<String> tableName,

  /// Table version for the output data schema. Defaults to `LATEST`.
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'databaseName': databaseName,
      'region': ?region,
      'roleArn': roleArn,
      'tableName': tableName,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
