// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_config_response.dart';

/// The configuration for exporting to BigQuery.
class const GoogleCloudHealthcareV1FhirBigQueryDestinationResponse({
  /// BigQuery URI to an existing dataset, up to 2000 characters long, in the format `bq://projectId.bqDatasetId`.
  required final pulumi.Input<String> datasetUri,

  /// If this flag is `TRUE`, all tables are deleted from the dataset before the new exported tables are written. If the flag is not set and the destination dataset contains tables, the export call returns an error. If `write_disposition` is specified, this parameter is ignored. force=false is equivalent to write_disposition=WRITE_EMPTY and force=true is equivalent to write_disposition=WRITE_TRUNCATE.
  required final pulumi.Input<bool> force,

  /// The configuration for the exported BigQuery schema.
  required final pulumi.Input<SchemaConfigResponse> schemaConfig,

  /// Determines if existing data in the destination dataset is overwritten, appended to, or not written if the tables contain data. If a write_disposition is specified, the `force` parameter is ignored.
  required final pulumi.Input<String> writeDisposition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetUri': datasetUri,
      'force': force,
      'schemaConfig':
          pulumi.Input.mapInputValue<
            SchemaConfigResponse,
            Map<String, dynamic>
          >(schemaConfig, (value) => value.toMap()),
      'writeDisposition': writeDisposition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetUri: pulumi.decodeInput(map['datasetUri'], pulumi.decodeString),
      force: pulumi.decodeInput(map['force'], pulumi.decodeBool),
      schemaConfig: pulumi.decodeObjectInput(
        map['schemaConfig'],
        SchemaConfigResponse.fromMap,
      ),
      writeDisposition: pulumi.decodeInput(
        map['writeDisposition'],
        pulumi.decodeString,
      ),
    );
  }
}
