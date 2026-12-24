// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_digitaltwins_get_time_series_database_connection_args_doc}
/// Arguments for getTimeSeriesDatabaseConnection.
/// {@endtemplate}
/// {@macro pulumi_digitaltwins_get_time_series_database_connection_args_doc}
class const GetTimeSeriesDatabaseConnectionArgs({
  /// The name of the resource group that contains the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceName,

  /// Name of time series database connection.
  required final pulumi.Input<String> timeSeriesDatabaseConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'timeSeriesDatabaseConnectionName': timeSeriesDatabaseConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      timeSeriesDatabaseConnectionName: pulumi.decodeInput(
        map['timeSeriesDatabaseConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
