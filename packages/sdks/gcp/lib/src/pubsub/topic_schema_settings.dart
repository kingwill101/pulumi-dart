// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicSchemaSettings({
  /// The encoding of messages validated against schema.
  /// Default value is `ENCODING_UNSPECIFIED`.
  /// Possible values are: `ENCODING_UNSPECIFIED`, `JSON`, `BINARY`.
  final pulumi.Input<String?>? encoding,

  /// The minimum (inclusive) revision allowed for validating messages. If empty or not present, allow any revision to be validated against lastRevision or any revision created before.
  final pulumi.Input<String?>? firstRevisionId,

  /// The maximum (inclusive) revision allowed for validating messages. If empty or not present, allow any revision to be validated against firstRevision or any revision created after.
  final pulumi.Input<String?>? lastRevisionId,

  /// The name of the schema that messages published should be
  /// validated against. Format is projects/{project}/schemas/{schema}.
  /// The value of this field will be _deleted-schema_
  /// if the schema has been deleted.
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding': ?encoding,
      'firstRevisionId': ?firstRevisionId,
      'lastRevisionId': ?lastRevisionId,
      'schema': schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      firstRevisionId: pulumi.decodeOptionalInput(
        map['firstRevisionId'],
        pulumi.decodeString,
      ),
      lastRevisionId: pulumi.decodeOptionalInput(
        map['lastRevisionId'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
    );
  }
}
