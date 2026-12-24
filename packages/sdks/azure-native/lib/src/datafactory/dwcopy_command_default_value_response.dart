// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Default value.
class const DWCopyCommandDefaultValueResponse({
  /// Column name. Type: object (or Expression with resultType string).
  final pulumi.Input<dynamic>? columnName,

  /// The default value of the column. Type: object (or Expression with resultType string).
  final pulumi.Input<dynamic>? defaultValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': ?columnName,
      'defaultValue': ?defaultValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeOptionalInput(
        map['columnName'],
        (value) => value,
      ),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        (value) => value,
      ),
    );
  }
}
