// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedMaintenanceWindowStatus.
class const GetManagedMaintenanceWindowStatusResult({
  /// If updates can be applied.
  final bool? canApplyUpdates,

  /// Indicates if the region is ready to configure maintenance windows.
  final bool? isRegionReady,

  /// If maintenance window is active.
  final bool? isWindowActive,

  /// If maintenance window is enabled on this cluster.
  final bool? isWindowEnabled,

  /// Last window end time in UTC.
  final String? lastWindowEndTimeUTC,

  /// Last window start time in UTC.
  final String? lastWindowStartTimeUTC,

  /// Last window update time in UTC.
  final String? lastWindowStatusUpdateAtUTC,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canApplyUpdates': ?canApplyUpdates,
      'isRegionReady': ?isRegionReady,
      'isWindowActive': ?isWindowActive,
      'isWindowEnabled': ?isWindowEnabled,
      'lastWindowEndTimeUTC': ?lastWindowEndTimeUTC,
      'lastWindowStartTimeUTC': ?lastWindowStartTimeUTC,
      'lastWindowStatusUpdateAtUTC': ?lastWindowStatusUpdateAtUTC,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canApplyUpdates: pulumi.decodeOptional(
        map['canApplyUpdates'],
        pulumi.decodeBool,
      ),
      isRegionReady: pulumi.decodeOptional(
        map['isRegionReady'],
        pulumi.decodeBool,
      ),
      isWindowActive: pulumi.decodeOptional(
        map['isWindowActive'],
        pulumi.decodeBool,
      ),
      isWindowEnabled: pulumi.decodeOptional(
        map['isWindowEnabled'],
        pulumi.decodeBool,
      ),
      lastWindowEndTimeUTC: pulumi.decodeOptional(
        map['lastWindowEndTimeUTC'],
        pulumi.decodeString,
      ),
      lastWindowStartTimeUTC: pulumi.decodeOptional(
        map['lastWindowStartTimeUTC'],
        pulumi.decodeString,
      ),
      lastWindowStatusUpdateAtUTC: pulumi.decodeOptional(
        map['lastWindowStatusUpdateAtUTC'],
        pulumi.decodeString,
      ),
    );
  }
}
