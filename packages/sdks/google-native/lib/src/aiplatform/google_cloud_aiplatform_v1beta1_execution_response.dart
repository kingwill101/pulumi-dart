// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Instance of a general execution.
class const GoogleCloudAiplatformV1beta1ExecutionResponse({
  /// Timestamp when this Execution was created.
  required final pulumi.Input<String> createTime,

  /// Description of the Execution
  required final pulumi.Input<String> description,

  /// User provided display name of the Execution. May be up to 128 Unicode characters.
  required final pulumi.Input<String> displayName,

  /// An eTag used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  required final pulumi.Input<String> etag,

  /// The labels with user-defined metadata to organize your Executions. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. No more than 64 user labels can be associated with one Execution (System labels are excluded).
  required final pulumi.Input<Map<String, String>> labels,

  /// Properties of the Execution. Top level metadata keys' heading and trailing spaces will be trimmed. The size of this field should not exceed 200KB.
  required final pulumi.Input<Map<String, String>> metadata,

  /// The resource name of the Execution.
  required final pulumi.Input<String> name,

  /// The title of the schema describing the metadata. Schema title and version is expected to be registered in earlier Create Schema calls. And both are used together as unique identifiers to identify schemas within the local metadata store.
  required final pulumi.Input<String> schemaTitle,

  /// The version of the schema in `schema_title` to use. Schema title and version is expected to be registered in earlier Create Schema calls. And both are used together as unique identifiers to identify schemas within the local metadata store.
  required final pulumi.Input<String> schemaVersion,

  /// The state of this Execution. This is a property of the Execution, and does not imply or capture any ongoing process. This property is managed by clients (such as Vertex AI Pipelines) and the system does not prescribe or check the validity of state transitions.
  required final pulumi.Input<String> state,

  /// Timestamp when this Execution was last updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'description': description,
      'displayName': displayName,
      'etag': etag,
      'labels': labels,
      'metadata': metadata,
      'name': name,
      'schemaTitle': schemaTitle,
      'schemaVersion': schemaVersion,
      'state': state,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schemaTitle: pulumi.decodeInput(map['schemaTitle'], pulumi.decodeString),
      schemaVersion: pulumi.decodeInput(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
