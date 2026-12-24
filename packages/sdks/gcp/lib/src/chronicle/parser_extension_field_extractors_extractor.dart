// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ParserExtensionFieldExtractorsExtractor({
  /// Path in generated event which is to be populated. This is required if the
  /// FieldExtractor is used to specify the parser extension.
  final pulumi.Input<String?>? destinationPath,

  /// Field path could be a json path, xml path or csv column name
  /// depending on log format. It refers to a section or substring in raw log.
  /// This is required if the FieldExtractor is used to specify the parser
  /// extension.
  final pulumi.Input<String?>? fieldPath,

  /// Operator used for precondition.
  /// Possible values:
  /// EQUALS
  /// NOT_EQUALS
  final pulumi.Input<String?>? preconditionOp,

  /// Precondition path could be a json path, xml path or csv column name
  /// depending on log format. It refers to a section or substring in raw log.
  final pulumi.Input<String?>? preconditionPath,

  /// Precondition value.
  final pulumi.Input<String?>? preconditionValue,

  /// Value to be mapped to the destination path directly.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPath': ?destinationPath,
      'fieldPath': ?fieldPath,
      'preconditionOp': ?preconditionOp,
      'preconditionPath': ?preconditionPath,
      'preconditionValue': ?preconditionValue,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPath: pulumi.decodeOptionalInput(
        map['destinationPath'],
        pulumi.decodeString,
      ),
      fieldPath: pulumi.decodeOptionalInput(
        map['fieldPath'],
        pulumi.decodeString,
      ),
      preconditionOp: pulumi.decodeOptionalInput(
        map['preconditionOp'],
        pulumi.decodeString,
      ),
      preconditionPath: pulumi.decodeOptionalInput(
        map['preconditionPath'],
        pulumi.decodeString,
      ),
      preconditionValue: pulumi.decodeOptionalInput(
        map['preconditionValue'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
