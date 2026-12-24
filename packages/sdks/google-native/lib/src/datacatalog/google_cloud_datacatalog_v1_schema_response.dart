// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_column_schema_response.dart';

/// Represents a schema, for example, a BigQuery, GoogleSQL, or Avro schema.
class const GoogleCloudDatacatalogV1SchemaResponse({
  /// The unified GoogleSQL-like schema of columns. The overall maximum number of columns and nested columns is 10,000. The maximum nested depth is 15 levels.
  required final pulumi.Input<
    List<GoogleCloudDatacatalogV1ColumnSchemaResponse>
  >
  columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDatacatalogV1ColumnSchemaResponse>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1ColumnSchemaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogV1ColumnSchemaResponse.fromMap,
        ),
      ),
    );
  }
}
