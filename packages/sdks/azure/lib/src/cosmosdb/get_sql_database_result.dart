// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_sql_database_autoscale_setting.dart';

/// Result data returned by getSqlDatabase.
class const GetSqlDatabaseResult({
  final String? accountName,

  /// An `autoscaleSettings` block as defined below.
  final List<GetSqlDatabaseAutoscaleSetting>? autoscaleSettings,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? resourceGroupName,

  /// The throughput of SQL database (RU/s).
  final int? throughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'autoscaleSettings': ?switch (autoscaleSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSqlDatabaseAutoscaleSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'throughput': ?throughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      autoscaleSettings: pulumi.decodeOptional(
        map['autoscaleSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSqlDatabaseAutoscaleSetting.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      throughput: pulumi.decodeOptional(map['throughput'], pulumi.decodeInt),
    );
  }
}
