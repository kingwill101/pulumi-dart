// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information of DPM Protected item.
class const DPMProtectedItemExtendedInfoResponse({
  /// Used Disk storage in bytes.
  final pulumi.Input<String?>? diskStorageUsedInBytes,

  /// To check if backup item is collocated.
  final pulumi.Input<bool?>? isCollocated,

  /// To check if backup item is cloud protected.
  final pulumi.Input<bool?>? isPresentOnCloud,

  /// Last backup status information on backup item.
  final pulumi.Input<String?>? lastBackupStatus,

  /// Last refresh time on backup item.
  final pulumi.Input<String?>? lastRefreshedAt,

  /// Oldest cloud recovery point time.
  final pulumi.Input<String?>? oldestRecoveryPoint,

  /// latest disk recovery point time.
  final pulumi.Input<String?>? onPremiseLatestRecoveryPoint,

  /// Oldest disk recovery point time.
  final pulumi.Input<String?>? onPremiseOldestRecoveryPoint,

  /// disk recovery point count.
  final pulumi.Input<int?>? onPremiseRecoveryPointCount,

  /// Attribute to provide information on various DBs.
  final pulumi.Input<Map<String, String>?>? protectableObjectLoadPath,

  /// To check if backup item is disk protected.
  final pulumi.Input<bool?>? protected,

  /// Protection group name of the backup item.
  final pulumi.Input<String?>? protectionGroupName,

  /// cloud recovery point count.
  final pulumi.Input<int?>? recoveryPointCount,

  /// total Disk storage in bytes.
  final pulumi.Input<String?>? totalDiskStorageSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskStorageUsedInBytes': ?diskStorageUsedInBytes,
      'isCollocated': ?isCollocated,
      'isPresentOnCloud': ?isPresentOnCloud,
      'lastBackupStatus': ?lastBackupStatus,
      'lastRefreshedAt': ?lastRefreshedAt,
      'oldestRecoveryPoint': ?oldestRecoveryPoint,
      'onPremiseLatestRecoveryPoint': ?onPremiseLatestRecoveryPoint,
      'onPremiseOldestRecoveryPoint': ?onPremiseOldestRecoveryPoint,
      'onPremiseRecoveryPointCount': ?onPremiseRecoveryPointCount,
      'protectableObjectLoadPath': ?protectableObjectLoadPath,
      'protected': ?protected,
      'protectionGroupName': ?protectionGroupName,
      'recoveryPointCount': ?recoveryPointCount,
      'totalDiskStorageSizeInBytes': ?totalDiskStorageSizeInBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskStorageUsedInBytes: pulumi.decodeOptionalInput(
        map['diskStorageUsedInBytes'],
        pulumi.decodeString,
      ),
      isCollocated: pulumi.decodeOptionalInput(
        map['isCollocated'],
        pulumi.decodeBool,
      ),
      isPresentOnCloud: pulumi.decodeOptionalInput(
        map['isPresentOnCloud'],
        pulumi.decodeBool,
      ),
      lastBackupStatus: pulumi.decodeOptionalInput(
        map['lastBackupStatus'],
        pulumi.decodeString,
      ),
      lastRefreshedAt: pulumi.decodeOptionalInput(
        map['lastRefreshedAt'],
        pulumi.decodeString,
      ),
      oldestRecoveryPoint: pulumi.decodeOptionalInput(
        map['oldestRecoveryPoint'],
        pulumi.decodeString,
      ),
      onPremiseLatestRecoveryPoint: pulumi.decodeOptionalInput(
        map['onPremiseLatestRecoveryPoint'],
        pulumi.decodeString,
      ),
      onPremiseOldestRecoveryPoint: pulumi.decodeOptionalInput(
        map['onPremiseOldestRecoveryPoint'],
        pulumi.decodeString,
      ),
      onPremiseRecoveryPointCount: pulumi.decodeOptionalInput(
        map['onPremiseRecoveryPointCount'],
        pulumi.decodeInt,
      ),
      protectableObjectLoadPath: pulumi.decodeOptionalInput(
        map['protectableObjectLoadPath'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      protected: pulumi.decodeOptionalInput(
        map['protected'],
        pulumi.decodeBool,
      ),
      protectionGroupName: pulumi.decodeOptionalInput(
        map['protectionGroupName'],
        pulumi.decodeString,
      ),
      recoveryPointCount: pulumi.decodeOptionalInput(
        map['recoveryPointCount'],
        pulumi.decodeInt,
      ),
      totalDiskStorageSizeInBytes: pulumi.decodeOptionalInput(
        map['totalDiskStorageSizeInBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
