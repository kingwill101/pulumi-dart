// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connector mapping property structure.
class const ConnectorMappingStructureResponse({
  /// The column name of the import file.
  required final pulumi.Input<String> columnName,

  /// Custom format specifier for input parsing.
  final pulumi.Input<String?>? customFormatSpecifier,

  /// Indicates if the column is encrypted.
  final pulumi.Input<bool?>? isEncrypted,

  /// The property name of the mapping entity.
  required final pulumi.Input<String> propertyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'customFormatSpecifier': ?customFormatSpecifier,
      'isEncrypted': ?isEncrypted,
      'propertyName': propertyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      customFormatSpecifier: pulumi.decodeOptionalInput(
        map['customFormatSpecifier'],
        pulumi.decodeString,
      ),
      isEncrypted: pulumi.decodeOptionalInput(
        map['isEncrypted'],
        pulumi.decodeBool,
      ),
      propertyName: pulumi.decodeInput(
        map['propertyName'],
        pulumi.decodeString,
      ),
    );
  }
}
