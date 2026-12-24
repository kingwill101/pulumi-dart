// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1beta1_column_schema_response.dart';

/// Represents a schema (e.g. BigQuery, GoogleSQL, Avro schema).
class const GoogleCloudDatacatalogV1beta1SchemaResponse({
  /// Schema of columns. A maximum of 10,000 columns and sub-columns can be specified.
  required final pulumi.Input<
    List<GoogleCloudDatacatalogV1beta1ColumnSchemaResponse>
  >
  columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDatacatalogV1beta1ColumnSchemaResponse>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1beta1ColumnSchemaResponse,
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
          GoogleCloudDatacatalogV1beta1ColumnSchemaResponse.fromMap,
        ),
      ),
    );
  }
}
