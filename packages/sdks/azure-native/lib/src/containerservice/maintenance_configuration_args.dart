// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window.dart';
import 'time_in_week.dart';
import 'time_span.dart';

/// {@template pulumi_containerservice_maintenance_configuration_args_doc}
/// The set of arguments for MaintenanceConfiguration.
/// {@endtemplate}
/// {@macro pulumi_containerservice_maintenance_configuration_args_doc}
class const MaintenanceConfigurationArgs({
  /// The name of the maintenance configuration.
  final pulumi.Input<String?>? configName,

  /// Maintenance window for the maintenance configuration.
  final pulumi.Input<MaintenanceWindow?>? maintenanceWindow,

  /// Time slots on which upgrade is not allowed.
  final pulumi.Input<List<TimeSpan>?>? notAllowedTime,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,

  /// Time slots during the week when planned maintenance is allowed to proceed. If two array entries specify the same day of the week, the applied configuration is the union of times in both entries.
  final pulumi.Input<List<TimeInWeek>?>? timeInWeek,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configName': ?configName,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'notAllowedTime':
          ?pulumi.Input.mapOptionalInputValue<
            List<TimeSpan>,
            List<Map<String, dynamic>>
          >(
            notAllowedTime,
            (value) => pulumi.Input.encodeList<TimeSpan, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'timeInWeek':
          ?pulumi.Input.mapOptionalInputValue<
            List<TimeInWeek>,
            List<Map<String, dynamic>>
          >(
            timeInWeek,
            (value) =>
                pulumi.Input.encodeList<TimeInWeek, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configName: pulumi.decodeOptionalInput(
        map['configName'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindow.fromMap,
      ),
      notAllowedTime: pulumi.decodeOptionalInput(
        map['notAllowedTime'],
        (value) => pulumi.decodeObjectList(value, TimeSpan.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      timeInWeek: pulumi.decodeOptionalInput(
        map['timeInWeek'],
        (value) => pulumi.decodeObjectList(value, TimeInWeek.fromMap),
      ),
    );
  }
}
