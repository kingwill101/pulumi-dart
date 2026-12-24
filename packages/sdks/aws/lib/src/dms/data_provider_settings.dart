// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_provider_settings_doc_db_settings.dart';
import 'data_provider_settings_ibm_db2_luw_settings.dart';
import 'data_provider_settings_ibm_db2_zos_settings.dart';
import 'data_provider_settings_maria_db_settings.dart';
import 'data_provider_settings_microsoft_sql_server_settings.dart';
import 'data_provider_settings_mongo_db_settings.dart';
import 'data_provider_settings_mysql_settings.dart';
import 'data_provider_settings_oracle_settings.dart';
import 'data_provider_settings_postgresql_settings.dart';
import 'data_provider_settings_redshift_settings.dart';
import 'data_provider_settings_sybase_ase_settings.dart';

class const DataProviderSettings({
  /// Settings for the `docdb` engine. See `docDbSettings` Block below.
  final pulumi.Input<DataProviderSettingsDocDbSettings?>? docDbSettings,

  /// Settings for the `db2` engine. See `ibmDb2LuwSettings` Block below.
  final pulumi.Input<DataProviderSettingsIbmDb2LuwSettings?>? ibmDb2LuwSettings,

  /// Settings for the `db2-zos` engine. See `ibmDb2ZosSettings` Block below.
  final pulumi.Input<DataProviderSettingsIbmDb2ZosSettings?>? ibmDb2ZosSettings,

  /// Settings for the `mariadb` engine. See `mariaDbSettings` Block below.
  final pulumi.Input<DataProviderSettingsMariaDbSettings?>? mariaDbSettings,

  /// Settings for the `sqlserver` engine. See `microsoftSqlServerSettings` Block below.
  final pulumi.Input<DataProviderSettingsMicrosoftSqlServerSettings?>?
  microsoftSqlServerSettings,

  /// Settings for the `mongodb` engine. See `mongoDbSettings` Block below.
  final pulumi.Input<DataProviderSettingsMongoDbSettings?>? mongoDbSettings,

  /// Settings for the `mysql` and `aurora` engines. See `mysqlSettings` Block below.
  final pulumi.Input<DataProviderSettingsMysqlSettings?>? mysqlSettings,

  /// Settings for the `oracle` engine. See `oracleSettings` Block below.
  final pulumi.Input<DataProviderSettingsOracleSettings?>? oracleSettings,

  /// Settings for the `postgres` and `aurora-postgresql` engines. See `postgresqlSettings` Block below.
  final pulumi.Input<DataProviderSettingsPostgresqlSettings?>?
  postgresqlSettings,

  /// Settings for the `redshift` engine. See `redshiftSettings` Block below.
  final pulumi.Input<DataProviderSettingsRedshiftSettings?>? redshiftSettings,

  /// Settings for the `sybase` engine. See `sybaseAseSettings` Block below.
  final pulumi.Input<DataProviderSettingsSybaseAseSettings?>? sybaseAseSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'docDbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsDocDbSettings,
            Map<String, dynamic>
          >(docDbSettings, (value) => value.toMap()),
      'ibmDb2LuwSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsIbmDb2LuwSettings,
            Map<String, dynamic>
          >(ibmDb2LuwSettings, (value) => value.toMap()),
      'ibmDb2ZosSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsIbmDb2ZosSettings,
            Map<String, dynamic>
          >(ibmDb2ZosSettings, (value) => value.toMap()),
      'mariaDbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsMariaDbSettings,
            Map<String, dynamic>
          >(mariaDbSettings, (value) => value.toMap()),
      'microsoftSqlServerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsMicrosoftSqlServerSettings,
            Map<String, dynamic>
          >(microsoftSqlServerSettings, (value) => value.toMap()),
      'mongoDbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsMongoDbSettings,
            Map<String, dynamic>
          >(mongoDbSettings, (value) => value.toMap()),
      'mysqlSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsMysqlSettings,
            Map<String, dynamic>
          >(mysqlSettings, (value) => value.toMap()),
      'oracleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsOracleSettings,
            Map<String, dynamic>
          >(oracleSettings, (value) => value.toMap()),
      'postgresqlSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsPostgresqlSettings,
            Map<String, dynamic>
          >(postgresqlSettings, (value) => value.toMap()),
      'redshiftSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsRedshiftSettings,
            Map<String, dynamic>
          >(redshiftSettings, (value) => value.toMap()),
      'sybaseAseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataProviderSettingsSybaseAseSettings,
            Map<String, dynamic>
          >(sybaseAseSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      docDbSettings: pulumi.decodeOptionalObjectInput(
        map['docDbSettings'],
        DataProviderSettingsDocDbSettings.fromMap,
      ),
      ibmDb2LuwSettings: pulumi.decodeOptionalObjectInput(
        map['ibmDb2LuwSettings'],
        DataProviderSettingsIbmDb2LuwSettings.fromMap,
      ),
      ibmDb2ZosSettings: pulumi.decodeOptionalObjectInput(
        map['ibmDb2ZosSettings'],
        DataProviderSettingsIbmDb2ZosSettings.fromMap,
      ),
      mariaDbSettings: pulumi.decodeOptionalObjectInput(
        map['mariaDbSettings'],
        DataProviderSettingsMariaDbSettings.fromMap,
      ),
      microsoftSqlServerSettings: pulumi.decodeOptionalObjectInput(
        map['microsoftSqlServerSettings'],
        DataProviderSettingsMicrosoftSqlServerSettings.fromMap,
      ),
      mongoDbSettings: pulumi.decodeOptionalObjectInput(
        map['mongoDbSettings'],
        DataProviderSettingsMongoDbSettings.fromMap,
      ),
      mysqlSettings: pulumi.decodeOptionalObjectInput(
        map['mysqlSettings'],
        DataProviderSettingsMysqlSettings.fromMap,
      ),
      oracleSettings: pulumi.decodeOptionalObjectInput(
        map['oracleSettings'],
        DataProviderSettingsOracleSettings.fromMap,
      ),
      postgresqlSettings: pulumi.decodeOptionalObjectInput(
        map['postgresqlSettings'],
        DataProviderSettingsPostgresqlSettings.fromMap,
      ),
      redshiftSettings: pulumi.decodeOptionalObjectInput(
        map['redshiftSettings'],
        DataProviderSettingsRedshiftSettings.fromMap,
      ),
      sybaseAseSettings: pulumi.decodeOptionalObjectInput(
        map['sybaseAseSettings'],
        DataProviderSettingsSybaseAseSettings.fromMap,
      ),
    );
  }
}
