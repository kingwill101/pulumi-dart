// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_data_explorer_connection_properties.dart';

/// {@template pulumi_digitaltwins_time_series_database_connection_args_doc}
/// The set of arguments for TimeSeriesDatabaseConnection.
/// {@endtemplate}
/// {@macro pulumi_digitaltwins_time_series_database_connection_args_doc}
class const TimeSeriesDatabaseConnectionArgs({
  /// Properties of a specific time series database connection.
  final pulumi.Input<AzureDataExplorerConnectionProperties?>? properties,

  /// The name of the resource group that contains the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceName,

  /// Name of time series database connection.
  final pulumi.Input<String?>? timeSeriesDatabaseConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AzureDataExplorerConnectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'timeSeriesDatabaseConnectionName': ?timeSeriesDatabaseConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AzureDataExplorerConnectionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      timeSeriesDatabaseConnectionName: pulumi.decodeOptionalInput(
        map['timeSeriesDatabaseConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
