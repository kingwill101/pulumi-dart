// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableViewDefinitionRepresentation({
  /// Parameter that specifies the engine type of a specific representation. Valid values are `REDSHIFT`, `ATHENA`, and `SPARK`.
  final pulumi.Input<String?>? dialect,

  /// Parameter that specifies the version of the engine of a specific representation.
  final pulumi.Input<String?>? dialectVersion,

  /// Name of the connection to be used to validate the specific representation of the view.
  final pulumi.Input<String?>? validationConnection,

  /// String that represents the SQL query that describes the view with expanded resource ARNs.
  final pulumi.Input<String?>? viewExpandedText,

  /// String that represents the original SQL query that describes the view.
  final pulumi.Input<String?>? viewOriginalText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dialect': ?dialect,
      'dialectVersion': ?dialectVersion,
      'validationConnection': ?validationConnection,
      'viewExpandedText': ?viewExpandedText,
      'viewOriginalText': ?viewOriginalText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dialect: pulumi.decodeOptionalInput(map['dialect'], pulumi.decodeString),
      dialectVersion: pulumi.decodeOptionalInput(
        map['dialectVersion'],
        pulumi.decodeString,
      ),
      validationConnection: pulumi.decodeOptionalInput(
        map['validationConnection'],
        pulumi.decodeString,
      ),
      viewExpandedText: pulumi.decodeOptionalInput(
        map['viewExpandedText'],
        pulumi.decodeString,
      ),
      viewOriginalText: pulumi.decodeOptionalInput(
        map['viewOriginalText'],
        pulumi.decodeString,
      ),
    );
  }
}
