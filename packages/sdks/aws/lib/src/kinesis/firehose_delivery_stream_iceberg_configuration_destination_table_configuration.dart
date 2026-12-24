// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamIcebergConfigurationDestinationTableConfiguration({
  /// Name of the Apache Iceberg database.
  required final pulumi.Input<String> databaseName,

  /// Table specific S3 error output prefix. All the errors that occurred while delivering to this table will be prefixed with this value in S3 destination.
  final pulumi.Input<String?>? s3ErrorOutputPrefix,

  /// Name of the Apache Iceberg Table.
  required final pulumi.Input<String> tableName,

  /// List of unique keys for a given Apache Iceberg table. Firehose will use these for running Create, Update, or Delete operations on the given Iceberg table.
  final pulumi.Input<List<String>?>? uniqueKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      's3ErrorOutputPrefix': ?s3ErrorOutputPrefix,
      'tableName': tableName,
      'uniqueKeys': ?uniqueKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      s3ErrorOutputPrefix: pulumi.decodeOptionalInput(
        map['s3ErrorOutputPrefix'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      uniqueKeys: pulumi.decodeOptionalInput(
        map['uniqueKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
