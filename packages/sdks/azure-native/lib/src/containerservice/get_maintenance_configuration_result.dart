// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_response.dart';
import 'system_data_response.dart';
import 'time_in_week_response.dart';
import 'time_span_response.dart';

/// Result data returned by getMaintenanceConfiguration.
class const GetMaintenanceConfigurationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// Maintenance window for the maintenance configuration.
  final MaintenanceWindowResponse? maintenanceWindow,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// Time slots on which upgrade is not allowed.
  final List<TimeSpanResponse>? notAllowedTime,

  /// The system metadata relating to this resource.
  final SystemDataResponse? systemData,

  /// Time slots during the week when planned maintenance is allowed to proceed. If two array entries specify the same day of the week, the applied configuration is the union of times in both entries.
  final List<TimeInWeekResponse>? timeInWeek,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'maintenanceWindow': ?maintenanceWindow?.toMap(),
      'name': ?name,
      'notAllowedTime': ?switch (notAllowedTime) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TimeSpanResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'timeInWeek': ?switch (timeInWeek) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TimeInWeekResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeNullableObject(
        map['maintenanceWindow'],
        MaintenanceWindowResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notAllowedTime: pulumi.decodeOptional(
        map['notAllowedTime'],
        (value) => pulumi.decodeObjectList(value, TimeSpanResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeInWeek: pulumi.decodeOptional(
        map['timeInWeek'],
        (value) => pulumi.decodeObjectList(value, TimeInWeekResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
