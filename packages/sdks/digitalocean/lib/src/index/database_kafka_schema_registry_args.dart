// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_kafka_schema_registry_database_kafka_schema_registry_args_doc}
/// The set of arguments for DatabaseKafkaSchemaRegistry.
/// {@endtemplate}
/// {@macro pulumi_index_database_kafka_schema_registry_database_kafka_schema_registry_args_doc}
class const DatabaseKafkaSchemaRegistryArgs({
  /// The ID of the target Kafka cluster.
  required final pulumi.Input<String> clusterId,

  /// The schema definition as a string.
  required final pulumi.Input<String> schema,

  /// The schema type. Available values are: avro, json, or protobuf.
  required final pulumi.Input<String> schemaType,

  /// The name of the schema subject.
  required final pulumi.Input<String> subjectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'schema': schema,
      'schemaType': schemaType,
      'subjectName': subjectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
      schemaType: pulumi.decodeInput(map['schemaType'], pulumi.decodeString),
      subjectName: pulumi.decodeInput(map['subjectName'], pulumi.decodeString),
    );
  }
}
