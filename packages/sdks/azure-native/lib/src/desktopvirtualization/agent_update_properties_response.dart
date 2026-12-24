// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_properties_response.dart';

/// The session host configuration for updating agent, monitoring agent, and stack component.
class const AgentUpdatePropertiesResponse({
  /// Time zone for maintenance as defined in https://docs.microsoft.com/en-us/dotnet/api/system.timezoneinfo.findsystemtimezonebyid?view=net-5.0. Must be set if useLocalTime is true.
  final pulumi.Input<String?>? maintenanceWindowTimeZone,

  /// List of maintenance windows. Maintenance windows are 2 hours long.
  final pulumi.Input<List<MaintenanceWindowPropertiesResponse>?>?
  maintenanceWindows,

  /// The type of maintenance for session host components.
  final pulumi.Input<String?>? type,

  /// Whether to use localTime of the virtual machine.
  final pulumi.Input<bool?>? useSessionHostLocalTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceWindowTimeZone': ?maintenanceWindowTimeZone,
      'maintenanceWindows':
          ?pulumi.Input.mapOptionalInputValue<
            List<MaintenanceWindowPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            maintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  MaintenanceWindowPropertiesResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          MaintenanceWindowPropertiesResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      useSessionHostLocalTime: pulumi.decodeOptionalInput(
        map['useSessionHostLocalTime'],
        pulumi.decodeBool,
      ),
    );
  }
}
