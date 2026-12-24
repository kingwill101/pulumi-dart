// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Teradata import command settings.
class const TeradataImportCommandResponse({
  /// Additional format options for Teradata Copy Command. The format options only applies to direct copy from CSV source. Type: key value pairs (value should be string type) (or Expression with resultType object). Example: "additionalFormatOptions": { "timeFormat": "HHhMImSSs" }
  final pulumi.Input<dynamic>? additionalFormatOptions,

  /// The import setting type.
  /// Expected value is 'TeradataImportCommand'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalFormatOptions': ?additionalFormatOptions,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalFormatOptions: pulumi.decodeOptionalInput(
        map['additionalFormatOptions'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
