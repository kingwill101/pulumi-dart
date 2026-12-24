// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1beta1_table_spec_response.dart';
import 'google_cloud_datacatalog_v1beta1_view_spec_response.dart';

/// Describes a BigQuery table.
class const GoogleCloudDatacatalogV1beta1BigQueryTableSpecResponse({
  /// The table source type.
  required final pulumi.Input<String> tableSourceType,

  /// Spec of a BigQuery table. This field should only be populated if `table_source_type` is `BIGQUERY_TABLE`.
  required final pulumi.Input<GoogleCloudDatacatalogV1beta1TableSpecResponse>
  tableSpec,

  /// Table view specification. This field should only be populated if `table_source_type` is `BIGQUERY_VIEW`.
  required final pulumi.Input<GoogleCloudDatacatalogV1beta1ViewSpecResponse>
  viewSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tableSourceType': tableSourceType,
      'tableSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1beta1TableSpecResponse,
            Map<String, dynamic>
          >(tableSpec, (value) => value.toMap()),
      'viewSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1beta1ViewSpecResponse,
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
        GoogleCloudDatacatalogV1beta1TableSpecResponse.fromMap,
      ),
      viewSpec: pulumi.decodeObjectInput(
        map['viewSpec'],
        GoogleCloudDatacatalogV1beta1ViewSpecResponse.fromMap,
      ),
    );
  }
}
