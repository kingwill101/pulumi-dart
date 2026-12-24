// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fhir_store_stream_config_bigquery_destination_schema_config.dart';

class const FhirStoreStreamConfigBigqueryDestination({
  /// BigQuery URI to a dataset, up to 2000 characters long, in the format bq://projectId.bqDatasetId
  required final pulumi.Input<String> datasetUri,

  /// The configuration for the exported BigQuery schema.
  /// Structure is documented below.
  required final pulumi.Input<
    FhirStoreStreamConfigBigqueryDestinationSchemaConfig
  >
  schemaConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetUri': datasetUri,
      'schemaConfig':
          pulumi.Input.mapInputValue<
            FhirStoreStreamConfigBigqueryDestinationSchemaConfig,
            Map<String, dynamic>
          >(schemaConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetUri: pulumi.decodeInput(map['datasetUri'], pulumi.decodeString),
      schemaConfig: pulumi.decodeObjectInput(
        map['schemaConfig'],
        FhirStoreStreamConfigBigqueryDestinationSchemaConfig.fromMap,
      ),
    );
  }
}
