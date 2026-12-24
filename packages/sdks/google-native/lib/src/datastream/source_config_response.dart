// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_source_config_response.dart';
import 'oracle_source_config_response.dart';
import 'postgresql_source_config_response.dart';

/// The configuration of the stream source.
class const SourceConfigResponse({
  /// MySQL data source configuration.
  required final pulumi.Input<MysqlSourceConfigResponse> mysqlSourceConfig,

  /// Oracle data source configuration.
  required final pulumi.Input<OracleSourceConfigResponse> oracleSourceConfig,

  /// PostgreSQL data source configuration.
  required final pulumi.Input<PostgresqlSourceConfigResponse>
  postgresqlSourceConfig,

  /// Source connection profile resoource. Format: `projects/{project}/locations/{location}/connectionProfiles/{name}`
  required final pulumi.Input<String> sourceConnectionProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlSourceConfig':
          pulumi.Input.mapInputValue<
            MysqlSourceConfigResponse,
            Map<String, dynamic>
          >(mysqlSourceConfig, (value) => value.toMap()),
      'oracleSourceConfig':
          pulumi.Input.mapInputValue<
            OracleSourceConfigResponse,
            Map<String, dynamic>
          >(oracleSourceConfig, (value) => value.toMap()),
      'postgresqlSourceConfig':
          pulumi.Input.mapInputValue<
            PostgresqlSourceConfigResponse,
            Map<String, dynamic>
          >(postgresqlSourceConfig, (value) => value.toMap()),
      'sourceConnectionProfile': sourceConnectionProfile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlSourceConfig: pulumi.decodeObjectInput(
        map['mysqlSourceConfig'],
        MysqlSourceConfigResponse.fromMap,
      ),
      oracleSourceConfig: pulumi.decodeObjectInput(
        map['oracleSourceConfig'],
        OracleSourceConfigResponse.fromMap,
      ),
      postgresqlSourceConfig: pulumi.decodeObjectInput(
        map['postgresqlSourceConfig'],
        PostgresqlSourceConfigResponse.fromMap,
      ),
      sourceConnectionProfile: pulumi.decodeInput(
        map['sourceConnectionProfile'],
        pulumi.decodeString,
      ),
    );
  }
}
