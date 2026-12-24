// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of column in sync group table.
class const SyncGroupSchemaTableColumnResponse({
  /// Data size of the column.
  final pulumi.Input<String?>? dataSize,

  /// Data type of the column.
  final pulumi.Input<String?>? dataType,

  /// Quoted name of sync group table column.
  final pulumi.Input<String?>? quotedName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSize': ?dataSize,
      'dataType': ?dataType,
      'quotedName': ?quotedName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSize: pulumi.decodeOptionalInput(
        map['dataSize'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      quotedName: pulumi.decodeOptionalInput(
        map['quotedName'],
        pulumi.decodeString,
      ),
    );
  }
}
