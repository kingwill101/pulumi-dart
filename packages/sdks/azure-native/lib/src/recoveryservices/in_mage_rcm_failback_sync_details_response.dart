// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageRcmFailback disk level sync details.
class const InMageRcmFailbackSyncDetailsResponse({
  /// The bytes transferred in last 15 minutes from source VM to target.
  required final pulumi.Input<double> last15MinutesTransferredBytes,

  /// The time of the last data transfer from source VM to target.
  required final pulumi.Input<String> lastDataTransferTimeUtc,

  /// The last refresh time.
  required final pulumi.Input<String> lastRefreshTime,

  /// The total processed bytes. This includes bytes that are transferred from source VM to target and matched bytes.
  required final pulumi.Input<double> processedBytes,

  /// The progress health.
  required final pulumi.Input<String> progressHealth,

  /// Progress in percentage. Progress percentage is calculated based on processed bytes.
  required final pulumi.Input<int> progressPercentage,

  /// The start time.
  required final pulumi.Input<String> startTime,

  /// The transferred bytes from source VM to azure for the disk.
  required final pulumi.Input<double> transferredBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'last15MinutesTransferredBytes': last15MinutesTransferredBytes,
      'lastDataTransferTimeUtc': lastDataTransferTimeUtc,
      'lastRefreshTime': lastRefreshTime,
      'processedBytes': processedBytes,
      'progressHealth': progressHealth,
      'progressPercentage': progressPercentage,
      'startTime': startTime,
      'transferredBytes': transferredBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      last15MinutesTransferredBytes: pulumi.decodeInput(
        map['last15MinutesTransferredBytes'],
        pulumi.decodeNumber,
      ),
      lastDataTransferTimeUtc: pulumi.decodeInput(
        map['lastDataTransferTimeUtc'],
        pulumi.decodeString,
      ),
      lastRefreshTime: pulumi.decodeInput(
        map['lastRefreshTime'],
        pulumi.decodeString,
      ),
      processedBytes: pulumi.decodeInput(
        map['processedBytes'],
        pulumi.decodeNumber,
      ),
      progressHealth: pulumi.decodeInput(
        map['progressHealth'],
        pulumi.decodeString,
      ),
      progressPercentage: pulumi.decodeInput(
        map['progressPercentage'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      transferredBytes: pulumi.decodeInput(
        map['transferredBytes'],
        pulumi.decodeNumber,
      ),
    );
  }
}
