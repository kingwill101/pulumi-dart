// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_properties.dart';

/// The session host configuration for updating agent, monitoring agent, and stack component.
class const AgentUpdateProperties({
  /// Time zone for maintenance as defined in https://docs.microsoft.com/en-us/dotnet/api/system.timezoneinfo.findsystemtimezonebyid?view=net-5.0. Must be set if useLocalTime is true.
  final pulumi.Input<String?>? maintenanceWindowTimeZone,

  /// List of maintenance windows. Maintenance windows are 2 hours long.
  final pulumi.Input<List<MaintenanceWindowProperties>?>? maintenanceWindows,

  /// The type of maintenance for session host components.
  final pulumi.Input<dynamic>? type,

  /// Whether to use localTime of the virtual machine.
  final pulumi.Input<bool?>? useSessionHostLocalTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceWindowTimeZone': ?maintenanceWindowTimeZone,
      'maintenanceWindows':
          ?pulumi.Input.mapOptionalInputValue<
            List<MaintenanceWindowProperties>,
            List<Map<String, dynamic>>
          >(
            maintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  MaintenanceWindowProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
      'useSessionHostLocalTime': ?useSessionHostLocalTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceWindowTimeZone: pulumi.decodeOptionalInput(
        map['maintenanceWindowTimeZone'],
        pulumi.decodeString,
      ),
      maintenanceWindows: pulumi.decodeOptionalInput(
        map['maintenanceWindows'],
        (value) =>
            pulumi.decodeObjectList(value, MaintenanceWindowProperties.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      useSessionHostLocalTime: pulumi.decodeOptionalInput(
        map['useSessionHostLocalTime'],
        pulumi.decodeBool,
      ),
    );
  }
}
