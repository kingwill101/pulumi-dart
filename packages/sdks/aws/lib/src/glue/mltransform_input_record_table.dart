// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MLTransformInputRecordTable({
  /// Unique identifier for the AWS Glue Data Catalog.
  final pulumi.Input<String?>? catalogId,

  /// Name of the connection to the AWS Glue Data Catalog.
  final pulumi.Input<String?>? connectionName,

  /// Database name in the AWS Glue Data Catalog.
  required final pulumi.Input<String> databaseName,

  /// Table name in the AWS Glue Data Catalog.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'connectionName': ?connectionName,
      'databaseName': databaseName,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
