// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_column_schema_looker_column_spec_type.dart';

/// Column info specific to Looker System.
class const GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpec({
  /// Looker specific column type of this column.
  final pulumi.Input<GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpecType?>?
  type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpecType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpecType.fromValue,
      ),
    );
  }
}
