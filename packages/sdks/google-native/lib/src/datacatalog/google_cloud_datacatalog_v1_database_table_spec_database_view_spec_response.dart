// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification that applies to database view.
class const GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecResponse({
  /// Name of a singular table this view reflects one to one.
  required final pulumi.Input<String> baseTable,

  /// SQL query used to generate this view.
  required final pulumi.Input<String> sqlQuery,

  /// Type of this view.
  required final pulumi.Input<String> viewType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseTable': baseTable,
      'sqlQuery': sqlQuery,
      'viewType': viewType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseTable: pulumi.decodeInput(map['baseTable'], pulumi.decodeString),
      sqlQuery: pulumi.decodeInput(map['sqlQuery'], pulumi.decodeString),
      viewType: pulumi.decodeInput(map['viewType'], pulumi.decodeString),
    );
  }
}
