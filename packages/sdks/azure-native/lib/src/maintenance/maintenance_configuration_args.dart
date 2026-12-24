// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'input_patch_configuration.dart';

/// {@template pulumi_maintenance_maintenance_configuration_args_doc}
/// The set of arguments for MaintenanceConfiguration.
/// {@endtemplate}
/// {@macro pulumi_maintenance_maintenance_configuration_args_doc}
class const MaintenanceConfigurationArgs({
  /// Duration of the maintenance window in HH:mm format. If not provided, default value will be used based on maintenance scope provided. Example: 05:00.
  final pulumi.Input<String?>? duration,

  /// Effective expiration date of the maintenance window in YYYY-MM-DD hh:mm format. The window will be created in the time zone provided and adjusted to daylight savings according to that time zone. Expiration date must be set to a future date. If not provided, it will be set to the maximum datetime 9999-12-31 23:59:59.
  final pulumi.Input<String?>? expirationDateTime,

  /// Gets or sets extensionProperties of the maintenanceConfiguration
  final pulumi.Input<Map<String, String>?>? extensionProperties,

  /// The input parameters to be passed to the patch run operation.
  final pulumi.Input<InputPatchConfiguration?>? installPatches,

  /// Gets or sets location of the resource
  final pulumi.Input<String?>? location,

  /// Gets or sets maintenanceScope of the configuration
  final pulumi.Input<dynamic>? maintenanceScope,

  /// Gets or sets namespace of the resource
  final pulumi.Input<String?>? namespace,

  /// Rate at which a Maintenance window is expected to recur. The rate can be expressed as daily, weekly, or monthly schedules. Daily schedule are formatted as recurEvery: [Frequency as integer]['Day(s)']. If no frequency is provided, the default frequency is 1. Daily schedule examples are recurEvery: Day, recurEvery: 3Days.  Weekly schedule are formatted as recurEvery: [Frequency as integer]['Week(s)'] [Optional comma separated list of weekdays Monday-Sunday]. Weekly schedule examples are recurEvery: 3Weeks, recurEvery: Week Saturday,Sunday. Monthly schedules are formatted as [Frequency as integer]['Month(s)'] [Comma separated list of month days] or [Frequency as integer]['Month(s)'] [Week of Month (First, Second, Third, Fourth, Last)] [Weekday Monday-Sunday] [Optional Offset(No. of days)]. Offset value must be between -6 to 6 inclusive. Monthly schedule examples are recurEvery: Month, recurEvery: 2Months, recurEvery: Month day23,day24, recurEvery: Month Last Sunday, recurEvery: Month Fourth Monday, recurEvery: Month Last Sunday Offset-3, recurEvery: Month Third Sunday Offset6.
  final pulumi.Input<String?>? recurEvery,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the MaintenanceConfiguration
  final pulumi.Input<String?>? resourceName,

  /// Effective start date of the maintenance window in YYYY-MM-DD hh:mm format. The start date can be set to either the current date or future date. The window will be created in the time zone provided and adjusted to daylight savings according to that time zone.
  final pulumi.Input<String?>? startDateTime,

  /// Gets or sets tags of the resource
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the timezone. List of timezones can be obtained by executing [System.TimeZoneInfo]::GetSystemTimeZones() in PowerShell. Example: Pacific Standard Time, UTC, W. Europe Standard Time, Korea Standard Time, Cen. Australia Standard Time.
  final pulumi.Input<String?>? timeZone,

  /// Gets or sets the visibility of the configuration. The default value is 'Custom'
  final pulumi.Input<dynamic>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'expirationDateTime': ?expirationDateTime,
      'extensionProperties': ?extensionProperties,
      'installPatches':
          ?pulumi.Input.mapOptionalInputValue<
            InputPatchConfiguration,
            Map<String, dynamic>
          >(installPatches, (value) => value.toMap()),
      'location': ?location,
      'maintenanceScope': ?maintenanceScope,
      'namespace': ?namespace,
      'recurEvery': ?recurEvery,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'startDateTime': ?startDateTime,
      'tags': ?tags,
      'timeZone': ?timeZone,
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      expirationDateTime: pulumi.decodeOptionalInput(
        map['expirationDateTime'],
        pulumi.decodeString,
      ),
      extensionProperties: pulumi.decodeOptionalInput(
        map['extensionProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      installPatches: pulumi.decodeOptionalObjectInput(
        map['installPatches'],
        InputPatchConfiguration.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceScope: pulumi.decodeOptionalInput(
        map['maintenanceScope'],
        (value) => value,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      recurEvery: pulumi.decodeOptionalInput(
        map['recurEvery'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      startDateTime: pulumi.decodeOptionalInput(
        map['startDateTime'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        (value) => value,
      ),
    );
  }
}
