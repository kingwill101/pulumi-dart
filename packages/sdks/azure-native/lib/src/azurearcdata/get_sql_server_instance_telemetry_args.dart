// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_sql_server_instance_telemetry_args_doc}
/// Arguments for getSqlServerInstanceTelemetry.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_sql_server_instance_telemetry_args_doc}
class GetSqlServerInstanceTelemetryArgs {
  /// The aggregation type to use for the numerical columns in the dataset.
  final pulumi.Input<dynamic>? aggregationType;

  /// The list of database names to return telemetry for. If not specified, telemetry for all databases will be aggregated and returned.
  final pulumi.Input<List<String>?>? databaseNames;

  /// The name of the telemetry dataset to retrieve.
  final pulumi.Input<String> datasetName;

  /// The end time for the time range to fetch telemetry for. If not specified, the current time is used.
  final pulumi.Input<String?>? endTime;

  /// The time granularity to fetch telemetry for. This is an ISO8601 duration. Examples: PT15M, PT1H, P1D
  final pulumi.Input<String?>? interval;

  /// The name of the Azure resource group
  final pulumi.Input<String> resourceGroupName;

  /// Name of SQL Server Instance
  final pulumi.Input<String> sqlServerInstanceName;

  /// The start time for the time range to fetch telemetry for. If not specified, the current time minus 1 hour is used.
  final pulumi.Input<String?>? startTime;

  /// Creates a new [GetSqlServerInstanceTelemetryArgs].
  /// [aggregationType] The aggregation type to use for the numerical columns in the dataset.
  /// [databaseNames] The list of database names to return telemetry for. If not specified, telemetry for all databases will be aggregated and returned.
  /// [datasetName] The name of the telemetry dataset to retrieve.
  /// [endTime] The end time for the time range to fetch telemetry for. If not specified, the current time is used.
  /// [interval] The time granularity to fetch telemetry for. This is an ISO8601 duration. Examples: PT15M, PT1H, P1D
  /// [resourceGroupName] The name of the Azure resource group
  /// [sqlServerInstanceName] Name of SQL Server Instance
  /// [startTime] The start time for the time range to fetch telemetry for. If not specified, the current time minus 1 hour is used.
  new({
    pulumi.Input<dynamic>? aggregationType,
    this.databaseNames,
    required this.datasetName,
    this.endTime,
    pulumi.Input<String?>? interval,
    required this.resourceGroupName,
    required this.sqlServerInstanceName,
    this.startTime,
  }) : aggregationType = aggregationType ?? pulumi.Input.fromValue('Average'),
       interval = interval ?? pulumi.Input.fromValue('PT1H');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationType': ?aggregationType,
      'databaseNames': ?databaseNames,
      'datasetName': datasetName,
      'endTime': ?endTime,
      'interval': ?interval,
      'resourceGroupName': resourceGroupName,
      'sqlServerInstanceName': sqlServerInstanceName,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationType: pulumi.decodeOptionalInput(
        map['aggregationType'],
        (value) => value,
      ),
      databaseNames: pulumi.decodeOptionalInput(
        map['databaseNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      datasetName: pulumi.decodeInput(map['datasetName'], pulumi.decodeString),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerInstanceName: pulumi.decodeInput(
        map['sqlServerInstanceName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
