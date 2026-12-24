// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowMetadataCatalogConfigGlueDataCatalog({
  /// Name of an existing Glue database to store the metadata tables that Amazon AppFlow creates.
  required final pulumi.Input<String> databaseName,

  /// ARN of the IAM role that grants Amazon AppFlow the permissions it needs to create Data Catalog tables, databases, and partitions.
  required final pulumi.Input<String> roleArn,

  /// Naming prefix for each Data Catalog table that Amazon AppFlow creates.
  required final pulumi.Input<String> tablePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'roleArn': roleArn,
      'tablePrefix': tablePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      tablePrefix: pulumi.decodeInput(map['tablePrefix'], pulumi.decodeString),
    );
  }
}
