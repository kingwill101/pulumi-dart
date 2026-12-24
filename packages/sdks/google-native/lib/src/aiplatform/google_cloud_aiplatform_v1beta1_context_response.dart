// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Instance of a general context.
class const GoogleCloudAiplatformV1beta1ContextResponse({
  /// Timestamp when this Context was created.
  required final pulumi.Input<String> createTime,

  /// Description of the Context
  required final pulumi.Input<String> description,

  /// User provided display name of the Context. May be up to 128 Unicode characters.
  required final pulumi.Input<String> displayName,

  /// An eTag used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  required final pulumi.Input<String> etag,

  /// The labels with user-defined metadata to organize your Contexts. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. No more than 64 user labels can be associated with one Context (System labels are excluded).
  required final pulumi.Input<Map<String, String>> labels,

  /// Properties of the Context. Top level metadata keys' heading and trailing spaces will be trimmed. The size of this field should not exceed 200KB.
  required final pulumi.Input<Map<String, String>> metadata,

  /// Immutable. The resource name of the Context.
  required final pulumi.Input<String> name,

  /// A list of resource names of Contexts that are parents of this Context. A Context may have at most 10 parent_contexts.
  required final pulumi.Input<List<String>> parentContexts,

  /// The title of the schema describing the metadata. Schema title and version is expected to be registered in earlier Create Schema calls. And both are used together as unique identifiers to identify schemas within the local metadata store.
  required final pulumi.Input<String> schemaTitle,

  /// The version of the schema in schema_name to use. Schema title and version is expected to be registered in earlier Create Schema calls. And both are used together as unique identifiers to identify schemas within the local metadata store.
  required final pulumi.Input<String> schemaVersion,

  /// Timestamp when this Context was last updated.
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
      'parentContexts': parentContexts,
      'schemaTitle': schemaTitle,
      'schemaVersion': schemaVersion,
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
      parentContexts: pulumi.decodeInput(
        map['parentContexts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schemaTitle: pulumi.decodeInput(map['schemaTitle'], pulumi.decodeString),
      schemaVersion: pulumi.decodeInput(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
