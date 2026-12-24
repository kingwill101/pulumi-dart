// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_parameters_amazon_elasticsearch.dart';
import 'data_source_parameters_athena.dart';
import 'data_source_parameters_aurora.dart';
import 'data_source_parameters_aurora_postgresql.dart';
import 'data_source_parameters_aws_iot_analytics.dart';
import 'data_source_parameters_databricks.dart';
import 'data_source_parameters_jira.dart';
import 'data_source_parameters_maria_db.dart';
import 'data_source_parameters_mysql.dart';
import 'data_source_parameters_oracle.dart';
import 'data_source_parameters_postgresql.dart';
import 'data_source_parameters_presto.dart';
import 'data_source_parameters_rds.dart';
import 'data_source_parameters_redshift.dart';
import 'data_source_parameters_s3.dart';
import 'data_source_parameters_service_now.dart';
import 'data_source_parameters_snowflake.dart';
import 'data_source_parameters_spark.dart';
import 'data_source_parameters_sql_server.dart';
import 'data_source_parameters_teradata.dart';
import 'data_source_parameters_twitter.dart';

class const DataSourceParameters({
  /// Parameters for connecting to Amazon Elasticsearch.
  final pulumi.Input<DataSourceParametersAmazonElasticsearch?>?
  amazonElasticsearch,

  /// Parameters for connecting to Athena.
  final pulumi.Input<DataSourceParametersAthena?>? athena,

  /// Parameters for connecting to Aurora MySQL.
  final pulumi.Input<DataSourceParametersAurora?>? aurora,

  /// Parameters for connecting to Aurora Postgresql.
  final pulumi.Input<DataSourceParametersAuroraPostgresql?>? auroraPostgresql,

  /// Parameters for connecting to AWS IoT Analytics.
  final pulumi.Input<DataSourceParametersAwsIotAnalytics?>? awsIotAnalytics,

  /// Parameters for connecting to Databricks.
  final pulumi.Input<DataSourceParametersDatabricks?>? databricks,

  /// Parameters for connecting to Jira.
  final pulumi.Input<DataSourceParametersJira?>? jira,

  /// Parameters for connecting to MariaDB.
  final pulumi.Input<DataSourceParametersMariaDb?>? mariaDb,

  /// Parameters for connecting to MySQL.
  final pulumi.Input<DataSourceParametersMysql?>? mysql,

  /// Parameters for connecting to Oracle.
  final pulumi.Input<DataSourceParametersOracle?>? oracle,

  /// Parameters for connecting to Postgresql.
  final pulumi.Input<DataSourceParametersPostgresql?>? postgresql,

  /// Parameters for connecting to Presto.
  final pulumi.Input<DataSourceParametersPresto?>? presto,

  /// Parameters for connecting to RDS.
  final pulumi.Input<DataSourceParametersRds?>? rds,

  /// Parameters for connecting to Redshift.
  final pulumi.Input<DataSourceParametersRedshift?>? redshift,

  /// Parameters for connecting to S3.
  final pulumi.Input<DataSourceParametersS3?>? s3,

  /// Parameters for connecting to ServiceNow.
  final pulumi.Input<DataSourceParametersServiceNow?>? serviceNow,

  /// Parameters for connecting to Snowflake.
  final pulumi.Input<DataSourceParametersSnowflake?>? snowflake,

  /// Parameters for connecting to Spark.
  final pulumi.Input<DataSourceParametersSpark?>? spark,

  /// Parameters for connecting to SQL Server.
  final pulumi.Input<DataSourceParametersSqlServer?>? sqlServer,

  /// Parameters for connecting to Teradata.
  final pulumi.Input<DataSourceParametersTeradata?>? teradata,

  /// Parameters for connecting to Twitter.
  final pulumi.Input<DataSourceParametersTwitter?>? twitter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonElasticsearch':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersAmazonElasticsearch,
            Map<String, dynamic>
          >(amazonElasticsearch, (value) => value.toMap()),
      'athena':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersAthena,
            Map<String, dynamic>
          >(athena, (value) => value.toMap()),
      'aurora':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersAurora,
            Map<String, dynamic>
          >(aurora, (value) => value.toMap()),
      'auroraPostgresql':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersAuroraPostgresql,
            Map<String, dynamic>
          >(auroraPostgresql, (value) => value.toMap()),
      'awsIotAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersAwsIotAnalytics,
            Map<String, dynamic>
          >(awsIotAnalytics, (value) => value.toMap()),
      'databricks':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersDatabricks,
            Map<String, dynamic>
          >(databricks, (value) => value.toMap()),
      'jira':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersJira,
            Map<String, dynamic>
          >(jira, (value) => value.toMap()),
      'mariaDb':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersMariaDb,
            Map<String, dynamic>
          >(mariaDb, (value) => value.toMap()),
      'mysql':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersMysql,
            Map<String, dynamic>
          >(mysql, (value) => value.toMap()),
      'oracle':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersOracle,
            Map<String, dynamic>
          >(oracle, (value) => value.toMap()),
      'postgresql':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersPostgresql,
            Map<String, dynamic>
          >(postgresql, (value) => value.toMap()),
      'presto':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersPresto,
            Map<String, dynamic>
          >(presto, (value) => value.toMap()),
      'rds':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersRds,
            Map<String, dynamic>
          >(rds, (value) => value.toMap()),
      'redshift':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersRedshift,
            Map<String, dynamic>
          >(redshift, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
      'serviceNow':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersServiceNow,
            Map<String, dynamic>
          >(serviceNow, (value) => value.toMap()),
      'snowflake':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersSnowflake,
            Map<String, dynamic>
          >(snowflake, (value) => value.toMap()),
      'spark':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersSpark,
            Map<String, dynamic>
          >(spark, (value) => value.toMap()),
      'sqlServer':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersSqlServer,
            Map<String, dynamic>
          >(sqlServer, (value) => value.toMap()),
      'teradata':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersTeradata,
            Map<String, dynamic>
          >(teradata, (value) => value.toMap()),
      'twitter':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParametersTwitter,
            Map<String, dynamic>
          >(twitter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonElasticsearch: pulumi.decodeOptionalObjectInput(
        map['amazonElasticsearch'],
        DataSourceParametersAmazonElasticsearch.fromMap,
      ),
      athena: pulumi.decodeOptionalObjectInput(
        map['athena'],
        DataSourceParametersAthena.fromMap,
      ),
      aurora: pulumi.decodeOptionalObjectInput(
        map['aurora'],
        DataSourceParametersAurora.fromMap,
      ),
      auroraPostgresql: pulumi.decodeOptionalObjectInput(
        map['auroraPostgresql'],
        DataSourceParametersAuroraPostgresql.fromMap,
      ),
      awsIotAnalytics: pulumi.decodeOptionalObjectInput(
        map['awsIotAnalytics'],
        DataSourceParametersAwsIotAnalytics.fromMap,
      ),
      databricks: pulumi.decodeOptionalObjectInput(
        map['databricks'],
        DataSourceParametersDatabricks.fromMap,
      ),
      jira: pulumi.decodeOptionalObjectInput(
        map['jira'],
        DataSourceParametersJira.fromMap,
      ),
      mariaDb: pulumi.decodeOptionalObjectInput(
        map['mariaDb'],
        DataSourceParametersMariaDb.fromMap,
      ),
      mysql: pulumi.decodeOptionalObjectInput(
        map['mysql'],
        DataSourceParametersMysql.fromMap,
      ),
      oracle: pulumi.decodeOptionalObjectInput(
        map['oracle'],
        DataSourceParametersOracle.fromMap,
      ),
      postgresql: pulumi.decodeOptionalObjectInput(
        map['postgresql'],
        DataSourceParametersPostgresql.fromMap,
      ),
      presto: pulumi.decodeOptionalObjectInput(
        map['presto'],
        DataSourceParametersPresto.fromMap,
      ),
      rds: pulumi.decodeOptionalObjectInput(
        map['rds'],
        DataSourceParametersRds.fromMap,
      ),
      redshift: pulumi.decodeOptionalObjectInput(
        map['redshift'],
        DataSourceParametersRedshift.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        DataSourceParametersS3.fromMap,
      ),
      serviceNow: pulumi.decodeOptionalObjectInput(
        map['serviceNow'],
        DataSourceParametersServiceNow.fromMap,
      ),
      snowflake: pulumi.decodeOptionalObjectInput(
        map['snowflake'],
        DataSourceParametersSnowflake.fromMap,
      ),
      spark: pulumi.decodeOptionalObjectInput(
        map['spark'],
        DataSourceParametersSpark.fromMap,
      ),
      sqlServer: pulumi.decodeOptionalObjectInput(
        map['sqlServer'],
        DataSourceParametersSqlServer.fromMap,
      ),
      teradata: pulumi.decodeOptionalObjectInput(
        map['teradata'],
        DataSourceParametersTeradata.fromMap,
      ),
      twitter: pulumi.decodeOptionalObjectInput(
        map['twitter'],
        DataSourceParametersTwitter.fromMap,
      ),
    );
  }
}
