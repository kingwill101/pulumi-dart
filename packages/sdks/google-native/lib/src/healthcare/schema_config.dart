// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_config_schema_type.dart';
import 'time_partitioning.dart';

/// Configuration for the FHIR BigQuery schema. Determines how the server generates the schema.
class const SchemaConfig({
  /// The configuration for exported BigQuery tables to be partitioned by FHIR resource's last updated time column.
  final pulumi.Input<TimePartitioning?>? lastUpdatedPartitionConfig,

  /// The depth for all recursive structures in the output analytics schema. For example, `concept` in the CodeSystem resource is a recursive structure; when the depth is 2, the CodeSystem table will have a column called `concept.concept` but not `concept.concept.concept`. If not specified or set to 0, the server will use the default value 2. The maximum depth allowed is 5.
  final pulumi.Input<String?>? recursiveStructureDepth,

  /// Specifies the output schema type. Schema type is required.
  final pulumi.Input<SchemaConfigSchemaType?>? schemaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdatedPartitionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TimePartitioning,
            Map<String, dynamic>
          >(lastUpdatedPartitionConfig, (value) => value.toMap()),
      'recursiveStructureDepth': ?recursiveStructureDepth,
      'schemaType':
          ?pulumi.Input.mapOptionalInputValue<SchemaConfigSchemaType, String>(
            schemaType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdatedPartitionConfig: pulumi.decodeOptionalObjectInput(
        map['lastUpdatedPartitionConfig'],
        TimePartitioning.fromMap,
      ),
      recursiveStructureDepth: pulumi.decodeOptionalInput(
        map['recursiveStructureDepth'],
        pulumi.decodeString,
      ),
      schemaType: pulumi.decodeEnumOptionalInput(
        map['schemaType'],
        SchemaConfigSchemaType.fromValue,
      ),
    );
  }
}
