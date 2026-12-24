// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the volume free space policy
class const CloudTieringVolumeFreeSpacePolicyStatusResponse({
  /// Current volume free space percentage.
  required final pulumi.Input<int> currentVolumeFreeSpacePercent,

  /// In the case where multiple server endpoints are present in a volume, an effective free space policy is applied.
  required final pulumi.Input<int> effectiveVolumeFreeSpacePolicy,

  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentVolumeFreeSpacePercent': currentVolumeFreeSpacePercent,
      'effectiveVolumeFreeSpacePolicy': effectiveVolumeFreeSpacePolicy,
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentVolumeFreeSpacePercent: pulumi.decodeInput(
        map['currentVolumeFreeSpacePercent'],
        pulumi.decodeInt,
      ),
      effectiveVolumeFreeSpacePolicy: pulumi.decodeInput(
        map['effectiveVolumeFreeSpacePolicy'],
        pulumi.decodeInt,
      ),
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
