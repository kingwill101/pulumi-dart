// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties describing the software upgrade state of the cache.
class const CacheUpgradeStatusResponse({
  /// Version string of the firmware currently installed on this cache.
  required final pulumi.Input<String> currentFirmwareVersion,

  /// Time at which the pending firmware update will automatically be installed on the cache.
  required final pulumi.Input<String> firmwareUpdateDeadline,

  /// True if there is a firmware update ready to install on this cache. The firmware will automatically be installed after firmwareUpdateDeadline if not triggered earlier via the upgrade operation.
  required final pulumi.Input<String> firmwareUpdateStatus,

  /// Time of the last successful firmware update.
  required final pulumi.Input<String> lastFirmwareUpdate,

  /// When firmwareUpdateAvailable is true, this field holds the version string for the update.
  required final pulumi.Input<String> pendingFirmwareVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentFirmwareVersion': currentFirmwareVersion,
      'firmwareUpdateDeadline': firmwareUpdateDeadline,
      'firmwareUpdateStatus': firmwareUpdateStatus,
      'lastFirmwareUpdate': lastFirmwareUpdate,
      'pendingFirmwareVersion': pendingFirmwareVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentFirmwareVersion: pulumi.decodeInput(
        map['currentFirmwareVersion'],
        pulumi.decodeString,
      ),
      firmwareUpdateDeadline: pulumi.decodeInput(
        map['firmwareUpdateDeadline'],
        pulumi.decodeString,
      ),
      firmwareUpdateStatus: pulumi.decodeInput(
        map['firmwareUpdateStatus'],
        pulumi.decodeString,
      ),
      lastFirmwareUpdate: pulumi.decodeInput(
        map['lastFirmwareUpdate'],
        pulumi.decodeString,
      ),
      pendingFirmwareVersion: pulumi.decodeInput(
        map['pendingFirmwareVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
