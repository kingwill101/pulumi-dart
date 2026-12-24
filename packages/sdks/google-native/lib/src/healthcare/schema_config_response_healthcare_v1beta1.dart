// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_partitioning_response_healthcare_v1beta1.dart';

/// Configuration for the FHIR BigQuery schema. Determines how the server generates the schema.
class const SchemaConfigResponseHealthcareV1beta1({
  /// The configuration for exported BigQuery tables to be partitioned by FHIR resource's last updated time column.
  required final pulumi.Input<TimePartitioningResponseHealthcareV1beta1>
  lastUpdatedPartitionConfig,

  /// The depth for all recursive structures in the output analytics schema. For example, `concept` in the CodeSystem resource is a recursive structure; when the depth is 2, the CodeSystem table will have a column called `concept.concept` but not `concept.concept.concept`. If not specified or set to 0, the server will use the default value 2. The maximum depth allowed is 5.
  required final pulumi.Input<String> recursiveStructureDepth,

  /// Specifies the output schema type. Schema type is required.
  required final pulumi.Input<String> schemaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdatedPartitionConfig':
          pulumi.Input.mapInputValue<
            TimePartitioningResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(lastUpdatedPartitionConfig, (value) => value.toMap()),
      'recursiveStructureDepth': recursiveStructureDepth,
      'schemaType': schemaType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdatedPartitionConfig: pulumi.decodeObjectInput(
        map['lastUpdatedPartitionConfig'],
        TimePartitioningResponseHealthcareV1beta1.fromMap,
      ),
      recursiveStructureDepth: pulumi.decodeInput(
        map['recursiveStructureDepth'],
        pulumi.decodeString,
      ),
      schemaType: pulumi.decodeInput(map['schemaType'], pulumi.decodeString),
    );
  }
}
