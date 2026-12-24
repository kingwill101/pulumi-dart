// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_settings_encoding.dart';

/// Settings for validating messages published against a schema.
class const SchemaSettings({
  /// Optional. The encoding of messages validated against `schema`.
  final pulumi.Input<SchemaSettingsEncoding?>? encoding,

  /// Optional. The minimum (inclusive) revision allowed for validating messages. If empty or not present, allow any revision to be validated against last_revision or any revision created before.
  final pulumi.Input<String?>? firstRevisionId,

  /// Optional. The maximum (inclusive) revision allowed for validating messages. If empty or not present, allow any revision to be validated against first_revision or any revision created after.
  final pulumi.Input<String?>? lastRevisionId,

  /// The name of the schema that messages published should be validated against. Format is `projects/{project}/schemas/{schema}`. The value of this field will be `_deleted-schema_` if the schema has been deleted.
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding':
          ?pulumi.Input.mapOptionalInputValue<SchemaSettingsEncoding, String>(
            encoding,
            (value) => value.wireValue,
          ),
      'firstRevisionId': ?firstRevisionId,
      'lastRevisionId': ?lastRevisionId,
      'schema': schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeEnumOptionalInput(
        map['encoding'],
        SchemaSettingsEncoding.fromValue,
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
