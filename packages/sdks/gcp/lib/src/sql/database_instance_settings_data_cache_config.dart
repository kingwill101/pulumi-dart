// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsDataCacheConfig({
  /// Whether data cache is enabled for the instance. Defaults to `true` for MYSQL Enterprise Plus and PostgreSQL Enterprise Plus instances only. For SQL Server Enterprise Plus instances it defaults to `false`.
  final pulumi.Input<bool?>? dataCacheEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataCacheEnabled': ?dataCacheEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCacheEnabled: pulumi.decodeOptionalInput(
        map['dataCacheEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
