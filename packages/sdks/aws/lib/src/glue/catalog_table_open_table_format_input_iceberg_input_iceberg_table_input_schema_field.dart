// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableOpenTableFormatInputIcebergInputIcebergTableInputSchemaField({
  /// Documentation or description text that provides additional context about the purpose and usage of this field. Length between 0 and 255 characters.
  final pulumi.Input<String?>? doc,

  /// Catalog ID, database name, and table name, separated by colons (`:`).
  required final pulumi.Input<int> id,

  /// Default value as JSON used to populate the field's value for all records that were written before the field was added to the schema.
  final pulumi.Input<String?>? initialDefault,

  /// Name of the table. For Hive compatibility, this must be entirely lowercase.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> name,

  /// Whether this field is required (non-nullable) or optional (nullable) in the table schema.
  required final pulumi.Input<bool> required,
  required final pulumi.Input<String> type,

  /// Default value as JSON used to populate the field's value for any records written after the field was added to the schema, if the writer does not supply the field's value.
  final pulumi.Input<String?>? writeDefault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doc': ?doc,
      'id': id,
      'initialDefault': ?initialDefault,
      'name': name,
      'required': required,
      'type': type,
      'writeDefault': ?writeDefault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doc: pulumi.decodeOptionalInput(map['doc'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      initialDefault: pulumi.decodeOptionalInput(
        map['initialDefault'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      writeDefault: pulumi.decodeOptionalInput(
        map['writeDefault'],
        pulumi.decodeString,
      ),
    );
  }
}
