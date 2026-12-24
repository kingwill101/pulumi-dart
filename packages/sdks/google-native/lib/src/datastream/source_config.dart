// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_source_config.dart';
import 'oracle_source_config.dart';
import 'postgresql_source_config.dart';

/// The configuration of the stream source.
class const SourceConfig({
  /// MySQL data source configuration.
  final pulumi.Input<MysqlSourceConfig?>? mysqlSourceConfig,

  /// Oracle data source configuration.
  final pulumi.Input<OracleSourceConfig?>? oracleSourceConfig,

  /// PostgreSQL data source configuration.
  final pulumi.Input<PostgresqlSourceConfig?>? postgresqlSourceConfig,

  /// Source connection profile resoource. Format: `projects/{project}/locations/{location}/connectionProfiles/{name}`
  required final pulumi.Input<String> sourceConnectionProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MysqlSourceConfig,
            Map<String, dynamic>
          >(mysqlSourceConfig, (value) => value.toMap()),
      'oracleSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            OracleSourceConfig,
            Map<String, dynamic>
          >(oracleSourceConfig, (value) => value.toMap()),
      'postgresqlSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PostgresqlSourceConfig,
            Map<String, dynamic>
          >(postgresqlSourceConfig, (value) => value.toMap()),
      'sourceConnectionProfile': sourceConnectionProfile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlSourceConfig: pulumi.decodeOptionalObjectInput(
        map['mysqlSourceConfig'],
        MysqlSourceConfig.fromMap,
      ),
      oracleSourceConfig: pulumi.decodeOptionalObjectInput(
        map['oracleSourceConfig'],
        OracleSourceConfig.fromMap,
      ),
      postgresqlSourceConfig: pulumi.decodeOptionalObjectInput(
        map['postgresqlSourceConfig'],
        PostgresqlSourceConfig.fromMap,
      ),
      sourceConnectionProfile: pulumi.decodeInput(
        map['sourceConnectionProfile'],
        pulumi.decodeString,
      ),
    );
  }
}
