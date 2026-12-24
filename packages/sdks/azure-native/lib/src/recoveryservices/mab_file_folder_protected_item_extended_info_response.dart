// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information on the backed up item.
class const MabFileFolderProtectedItemExtendedInfoResponse({
  /// Last time when the agent data synced to service.
  final pulumi.Input<String?>? lastRefreshedAt,

  /// The oldest backup copy available.
  final pulumi.Input<String?>? oldestRecoveryPoint,

  /// Number of backup copies associated with the backup item.
  final pulumi.Input<int?>? recoveryPointCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastRefreshedAt': ?lastRefreshedAt,
      'oldestRecoveryPoint': ?oldestRecoveryPoint,
      'recoveryPointCount': ?recoveryPointCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastRefreshedAt: pulumi.decodeOptionalInput(
        map['lastRefreshedAt'],
        pulumi.decodeString,
      ),
      oldestRecoveryPoint: pulumi.decodeOptionalInput(
        map['oldestRecoveryPoint'],
        pulumi.decodeString,
      ),
      recoveryPointCount: pulumi.decodeOptionalInput(
        map['recoveryPointCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
