// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageAzureV2 protected disk details.
class const InMageAzureV2ProtectedDiskDetailsResponse({
  /// The disk capacity in bytes.
  final pulumi.Input<double?>? diskCapacityInBytes,

  /// The disk id.
  final pulumi.Input<String?>? diskId,

  /// The disk name.
  final pulumi.Input<String?>? diskName,

  /// A value indicating whether disk is resized.
  final pulumi.Input<String?>? diskResized,

  /// The disk file system capacity in bytes.
  final pulumi.Input<double?>? fileSystemCapacityInBytes,

  /// The health error code for the disk.
  final pulumi.Input<String?>? healthErrorCode,

  /// The last RPO calculated time.
  final pulumi.Input<String?>? lastRpoCalculatedTime,

  /// The Progress Health.
  final pulumi.Input<String?>? progressHealth,

  /// The Progress Status.
  final pulumi.Input<String?>? progressStatus,

  /// The protection stage.
  final pulumi.Input<String?>? protectionStage,

  /// The PS data transit in MB.
  final pulumi.Input<double?>? psDataInMegaBytes,

  /// The resync duration in seconds.
  final pulumi.Input<double?>? resyncDurationInSeconds,

  /// The resync last 15 minutes transferred bytes.
  final pulumi.Input<double?>? resyncLast15MinutesTransferredBytes,

  /// The last data transfer time in UTC.
  final pulumi.Input<String?>? resyncLastDataTransferTimeUTC,

  /// The resync processed bytes.
  final pulumi.Input<double?>? resyncProcessedBytes,

  /// The resync progress percentage.
  final pulumi.Input<int?>? resyncProgressPercentage,

  /// A value indicating whether resync is required for this disk.
  final pulumi.Input<String?>? resyncRequired,

  /// The resync start time.
  final pulumi.Input<String?>? resyncStartTime,

  /// The resync total transferred bytes.
  final pulumi.Input<double?>? resyncTotalTransferredBytes,

  /// The RPO in seconds.
  final pulumi.Input<double?>? rpoInSeconds,

  /// The seconds to take for switch provider.
  final pulumi.Input<double?>? secondsToTakeSwitchProvider,

  /// The source data transit in MB.
  final pulumi.Input<double?>? sourceDataInMegaBytes,

  /// The target data transit in MB.
  final pulumi.Input<double?>? targetDataInMegaBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskCapacityInBytes': ?diskCapacityInBytes,
      'diskId': ?diskId,
      'diskName': ?diskName,
      'diskResized': ?diskResized,
      'fileSystemCapacityInBytes': ?fileSystemCapacityInBytes,
      'healthErrorCode': ?healthErrorCode,
      'lastRpoCalculatedTime': ?lastRpoCalculatedTime,
      'progressHealth': ?progressHealth,
      'progressStatus': ?progressStatus,
      'protectionStage': ?protectionStage,
      'psDataInMegaBytes': ?psDataInMegaBytes,
      'resyncDurationInSeconds': ?resyncDurationInSeconds,
      'resyncLast15MinutesTransferredBytes':
          ?resyncLast15MinutesTransferredBytes,
      'resyncLastDataTransferTimeUTC': ?resyncLastDataTransferTimeUTC,
      'resyncProcessedBytes': ?resyncProcessedBytes,
      'resyncProgressPercentage': ?resyncProgressPercentage,
      'resyncRequired': ?resyncRequired,
      'resyncStartTime': ?resyncStartTime,
      'resyncTotalTransferredBytes': ?resyncTotalTransferredBytes,
      'rpoInSeconds': ?rpoInSeconds,
      'secondsToTakeSwitchProvider': ?secondsToTakeSwitchProvider,
      'sourceDataInMegaBytes': ?sourceDataInMegaBytes,
      'targetDataInMegaBytes': ?targetDataInMegaBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskCapacityInBytes: pulumi.decodeOptionalInput(
        map['diskCapacityInBytes'],
        pulumi.decodeNumber,
      ),
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      diskName: pulumi.decodeOptionalInput(
        map['diskName'],
        pulumi.decodeString,
      ),
      diskResized: pulumi.decodeOptionalInput(
        map['diskResized'],
        pulumi.decodeString,
      ),
      fileSystemCapacityInBytes: pulumi.decodeOptionalInput(
        map['fileSystemCapacityInBytes'],
        pulumi.decodeNumber,
      ),
      healthErrorCode: pulumi.decodeOptionalInput(
        map['healthErrorCode'],
        pulumi.decodeString,
      ),
      lastRpoCalculatedTime: pulumi.decodeOptionalInput(
        map['lastRpoCalculatedTime'],
        pulumi.decodeString,
      ),
      progressHealth: pulumi.decodeOptionalInput(
        map['progressHealth'],
        pulumi.decodeString,
      ),
      progressStatus: pulumi.decodeOptionalInput(
        map['progressStatus'],
        pulumi.decodeString,
      ),
      protectionStage: pulumi.decodeOptionalInput(
        map['protectionStage'],
        pulumi.decodeString,
      ),
      psDataInMegaBytes: pulumi.decodeOptionalInput(
        map['psDataInMegaBytes'],
        pulumi.decodeNumber,
      ),
      resyncDurationInSeconds: pulumi.decodeOptionalInput(
        map['resyncDurationInSeconds'],
        pulumi.decodeNumber,
      ),
      resyncLast15MinutesTransferredBytes: pulumi.decodeOptionalInput(
        map['resyncLast15MinutesTransferredBytes'],
        pulumi.decodeNumber,
      ),
      resyncLastDataTransferTimeUTC: pulumi.decodeOptionalInput(
        map['resyncLastDataTransferTimeUTC'],
        pulumi.decodeString,
      ),
      resyncProcessedBytes: pulumi.decodeOptionalInput(
        map['resyncProcessedBytes'],
        pulumi.decodeNumber,
      ),
      resyncProgressPercentage: pulumi.decodeOptionalInput(
        map['resyncProgressPercentage'],
        pulumi.decodeInt,
      ),
      resyncRequired: pulumi.decodeOptionalInput(
        map['resyncRequired'],
        pulumi.decodeString,
      ),
      resyncStartTime: pulumi.decodeOptionalInput(
        map['resyncStartTime'],
        pulumi.decodeString,
      ),
      resyncTotalTransferredBytes: pulumi.decodeOptionalInput(
        map['resyncTotalTransferredBytes'],
        pulumi.decodeNumber,
      ),
      rpoInSeconds: pulumi.decodeOptionalInput(
        map['rpoInSeconds'],
        pulumi.decodeNumber,
      ),
      secondsToTakeSwitchProvider: pulumi.decodeOptionalInput(
        map['secondsToTakeSwitchProvider'],
        pulumi.decodeNumber,
      ),
      sourceDataInMegaBytes: pulumi.decodeOptionalInput(
        map['sourceDataInMegaBytes'],
        pulumi.decodeNumber,
      ),
      targetDataInMegaBytes: pulumi.decodeOptionalInput(
        map['targetDataInMegaBytes'],
        pulumi.decodeNumber,
      ),
    );
  }
}
