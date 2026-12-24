// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_table_spec_response.dart';
import 'google_cloud_datacatalog_v1_view_spec_response.dart';

/// Describes a BigQuery table.
class const GoogleCloudDatacatalogV1BigQueryTableSpecResponse({
  /// The table source type.
  required final pulumi.Input<String> tableSourceType,

  /// Specification of a BigQuery table. Populated only if the `table_source_type` is `BIGQUERY_TABLE`.
  required final pulumi.Input<GoogleCloudDatacatalogV1TableSpecResponse>
  tableSpec,

  /// Table view specification. Populated only if the `table_source_type` is `BIGQUERY_VIEW`.
  required final pulumi.Input<GoogleCloudDatacatalogV1ViewSpecResponse>
  viewSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tableSourceType': tableSourceType,
      'tableSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1TableSpecResponse,
            Map<String, dynamic>
          >(tableSpec, (value) => value.toMap()),
      'viewSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1ViewSpecResponse,
            Map<String, dynamic>
          >(viewSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tableSourceType: pulumi.decodeInput(
        map['tableSourceType'],
        pulumi.decodeString,
      ),
      tableSpec: pulumi.decodeObjectInput(
        map['tableSpec'],
        GoogleCloudDatacatalogV1TableSpecResponse.fromMap,
      ),
      viewSpec: pulumi.decodeObjectInput(
        map['viewSpec'],
        GoogleCloudDatacatalogV1ViewSpecResponse.fromMap,
      ),
    );
  }
}
