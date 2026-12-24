// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for validating messages published against a schema.
class const SchemaSettingsResponse({
  /// Optional. The encoding of messages validated against `schema`.
  required final pulumi.Input<String> encoding,

  /// Optional. The minimum (inclusive) revision allowed for validating messages. If empty or not present, allow any revision to be validated against last_revision or any revision created before.
  required final pulumi.Input<String> firstRevisionId,

  /// Optional. The maximum (inclusive) revision allowed for validating messages. If empty or not present, allow any revision to be validated against first_revision or any revision created after.
  required final pulumi.Input<String> lastRevisionId,

  /// The name of the schema that messages published should be validated against. Format is `projects/{project}/schemas/{schema}`. The value of this field will be `_deleted-schema_` if the schema has been deleted.
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding': encoding,
      'firstRevisionId': firstRevisionId,
      'lastRevisionId': lastRevisionId,
      'schema': schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
      firstRevisionId: pulumi.decodeInput(
        map['firstRevisionId'],
        pulumi.decodeString,
      ),
      lastRevisionId: pulumi.decodeInput(
        map['lastRevisionId'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
    );
  }
}
