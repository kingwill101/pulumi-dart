// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatabaseKafkaSchemaRegistry resources.
class const DatabaseKafkaSchemaRegistryState({
  /// The ID of the target Kafka cluster.
  final pulumi.Input<String?>? clusterId,

  /// The schema definition as a string.
  final pulumi.Input<String?>? schema,

  /// The schema type. Available values are: avro, json, or protobuf.
  final pulumi.Input<String?>? schemaType,

  /// The name of the schema subject.
  final pulumi.Input<String?>? subjectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'schema': ?schema,
      'schemaType': ?schemaType,
      'subjectName': ?subjectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      schemaType: pulumi.decodeOptionalInput(
        map['schemaType'],
        pulumi.decodeString,
      ),
      subjectName: pulumi.decodeOptionalInput(
        map['subjectName'],
        pulumi.decodeString,
      ),
    );
  }
}
