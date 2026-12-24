// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_sql_settings_datamigration_v1beta1.dart';

/// Specifies required connection parameters, and, optionally, the parameters required to create a Cloud SQL destination database instance.
class const CloudSqlConnectionProfileDatamigrationV1beta1({
  /// Immutable. Metadata used to create the destination Cloud SQL database.
  final pulumi.Input<CloudSqlSettingsDatamigrationV1beta1?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            CloudSqlSettingsDatamigrationV1beta1,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        CloudSqlSettingsDatamigrationV1beta1.fromMap,
      ),
    );
  }
}
