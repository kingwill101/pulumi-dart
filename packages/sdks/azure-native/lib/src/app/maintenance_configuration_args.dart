// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_entry.dart';

/// {@template pulumi_app_maintenance_configuration_args_doc}
/// The set of arguments for MaintenanceConfiguration.
/// {@endtemplate}
/// {@macro pulumi_app_maintenance_configuration_args_doc}
class const MaintenanceConfigurationArgs({
  /// The name of the maintenance configuration.
  final pulumi.Input<String?>? configName,

  /// The name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// List of maintenance schedules for a managed environment.
  required final pulumi.Input<List<ScheduledEntry>> scheduledEntries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configName': ?configName,
      'environmentName': environmentName,
      'resourceGroupName': resourceGroupName,
      'scheduledEntries':
          pulumi.Input.mapInputValue<
            List<ScheduledEntry>,
            List<Map<String, dynamic>>
          >(
            scheduledEntries,
            (value) =>
                pulumi.Input.encodeList<ScheduledEntry, Map<String, dynamic>>(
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
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduledEntries: pulumi.decodeInput(
        map['scheduledEntries'],
        (value) => pulumi.decodeObjectList(value, ScheduledEntry.fromMap),
      ),
    );
  }
}
