// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sql upsert option settings
class const SqlUpsertSettingsResponse({
  /// Schema name for interim table. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? interimSchemaName,

  /// Key column names for unique row identification. Type: array of strings (or Expression with resultType array of strings).
  final pulumi.Input<dynamic>? keys,

  /// Specifies whether to use temp db for upsert interim table. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? useTempDB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interimSchemaName': ?interimSchemaName,
      'keys': ?keys,
      'useTempDB': ?useTempDB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interimSchemaName: pulumi.decodeOptionalInput(
        map['interimSchemaName'],
        (value) => value,
      ),
      keys: pulumi.decodeOptionalInput(map['keys'], (value) => value),
      useTempDB: pulumi.decodeOptionalInput(map['useTempDB'], (value) => value),
    );
  }
}
