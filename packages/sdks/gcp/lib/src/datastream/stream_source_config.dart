// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mongodb_source_config.dart';
import 'stream_source_config_mysql_source_config.dart';
import 'stream_source_config_oracle_source_config.dart';
import 'stream_source_config_postgresql_source_config.dart';
import 'stream_source_config_salesforce_source_config.dart';
import 'stream_source_config_spanner_source_config.dart';
import 'stream_source_config_sql_server_source_config.dart';

class const StreamSourceConfig({
  /// MongoDB source configuration.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigMongodbSourceConfig?>?
  mongodbSourceConfig,

  /// MySQL data source configuration.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigMysqlSourceConfig?>? mysqlSourceConfig,

  /// MySQL data source configuration.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigOracleSourceConfig?>? oracleSourceConfig,

  /// PostgreSQL data source configuration.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigPostgresqlSourceConfig?>?
  postgresqlSourceConfig,

  /// Salesforce data source configuration.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigSalesforceSourceConfig?>?
  salesforceSourceConfig,

  /// Source connection profile resource. Format: projects/{project}/locations/{location}/connectionProfiles/{name}
  required final pulumi.Input<String> sourceConnectionProfile,

  /// Spanner data source configuration.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigSpannerSourceConfig?>?
  spannerSourceConfig,

  /// SQL Server data source configuration.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigSqlServerSourceConfig?>?
  sqlServerSourceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mongodbSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigMongodbSourceConfig,
            Map<String, dynamic>
          >(mongodbSourceConfig, (value) => value.toMap()),
      'mysqlSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigMysqlSourceConfig,
            Map<String, dynamic>
          >(mysqlSourceConfig, (value) => value.toMap()),
      'oracleSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigOracleSourceConfig,
            Map<String, dynamic>
          >(oracleSourceConfig, (value) => value.toMap()),
      'postgresqlSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigPostgresqlSourceConfig,
            Map<String, dynamic>
          >(postgresqlSourceConfig, (value) => value.toMap()),
      'salesforceSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigSalesforceSourceConfig,
            Map<String, dynamic>
          >(salesforceSourceConfig, (value) => value.toMap()),
      'sourceConnectionProfile': sourceConnectionProfile,
      'spannerSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigSpannerSourceConfig,
            Map<String, dynamic>
          >(spannerSourceConfig, (value) => value.toMap()),
      'sqlServerSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigSqlServerSourceConfig,
            Map<String, dynamic>
          >(sqlServerSourceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mongodbSourceConfig: pulumi.decodeOptionalObjectInput(
        map['mongodbSourceConfig'],
        StreamSourceConfigMongodbSourceConfig.fromMap,
      ),
      mysqlSourceConfig: pulumi.decodeOptionalObjectInput(
        map['mysqlSourceConfig'],
        StreamSourceConfigMysqlSourceConfig.fromMap,
      ),
      oracleSourceConfig: pulumi.decodeOptionalObjectInput(
        map['oracleSourceConfig'],
        StreamSourceConfigOracleSourceConfig.fromMap,
      ),
      postgresqlSourceConfig: pulumi.decodeOptionalObjectInput(
        map['postgresqlSourceConfig'],
        StreamSourceConfigPostgresqlSourceConfig.fromMap,
      ),
      salesforceSourceConfig: pulumi.decodeOptionalObjectInput(
        map['salesforceSourceConfig'],
        StreamSourceConfigSalesforceSourceConfig.fromMap,
      ),
      sourceConnectionProfile: pulumi.decodeInput(
        map['sourceConnectionProfile'],
        pulumi.decodeString,
      ),
      spannerSourceConfig: pulumi.decodeOptionalObjectInput(
        map['spannerSourceConfig'],
        StreamSourceConfigSpannerSourceConfig.fromMap,
      ),
      sqlServerSourceConfig: pulumi.decodeOptionalObjectInput(
        map['sqlServerSourceConfig'],
        StreamSourceConfigSqlServerSourceConfig.fromMap,
      ),
    );
  }
}
