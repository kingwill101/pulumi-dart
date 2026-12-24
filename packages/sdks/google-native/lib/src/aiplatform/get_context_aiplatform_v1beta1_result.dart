// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getContext.
class const GetContextAiplatformV1beta1Result({
  /// Timestamp when this Context was created.
  final String? createTime,

  /// Description of the Context
  final String? description,

  /// User provided display name of the Context. May be up to 128 Unicode characters.
  final String? displayName,

  /// An eTag used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final String? etag,

  /// The labels with user-defined metadata to organize your Contexts. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. No more than 64 user labels can be associated with one Context (System labels are excluded).
  final Map<String, String>? labels,

  /// Properties of the Context. Top level metadata keys' heading and trailing spaces will be trimmed. The size of this field should not exceed 200KB.
  final Map<String, String>? metadata,

  /// Immutable. The resource name of the Context.
  final String? name,

  /// A list of resource names of Contexts that are parents of this Context. A Context may have at most 10 parent_contexts.
  final List<String>? parentContexts,

  /// The title of the schema describing the metadata. Schema title and version is expected to be registered in earlier Create Schema calls. And both are used together as unique identifiers to identify schemas within the local metadata store.
  final String? schemaTitle,

  /// The version of the schema in schema_name to use. Schema title and version is expected to be registered in earlier Create Schema calls. And both are used together as unique identifiers to identify schemas within the local metadata store.
  final String? schemaVersion,

  /// Timestamp when this Context was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'labels': ?labels,
      'metadata': ?metadata,
      'name': ?name,
      'parentContexts': ?parentContexts,
      'schemaTitle': ?schemaTitle,
      'schemaVersion': ?schemaVersion,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentContexts: pulumi.decodeOptional(
        map['parentContexts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schemaTitle: pulumi.decodeOptional(
        map['schemaTitle'],
        pulumi.decodeString,
      ),
      schemaVersion: pulumi.decodeOptional(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
