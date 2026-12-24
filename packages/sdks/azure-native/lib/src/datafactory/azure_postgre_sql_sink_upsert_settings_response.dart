// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Database for PostgreSQL upsert option settings
class const AzurePostgreSqlSinkUpsertSettingsResponse({
  /// Key column names for unique row identification. Type: array of strings (or Expression with resultType array of strings).
  final pulumi.Input<dynamic>? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keys': ?keys};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeOptionalInput(map['keys'], (value) => value),
    );
  }
}
