// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information on Azure Workload for SQL specific backup item.
class const AzureVmWorkloadProtectedItemExtendedInfoResponse({
  /// The latest backup copy available for this backup item in archive tier
  final pulumi.Input<String?>? newestRecoveryPointInArchive,

  /// The oldest backup copy available for this backup item across all tiers.
  final pulumi.Input<String?>? oldestRecoveryPoint,

  /// The oldest backup copy available for this backup item in archive tier
  final pulumi.Input<String?>? oldestRecoveryPointInArchive,

  /// The oldest backup copy available for this backup item in vault tier
  final pulumi.Input<String?>? oldestRecoveryPointInVault,

  /// Indicates consistency of policy object and policy applied to this backup item.
  final pulumi.Input<String?>? policyState,

  /// Indicates consistency of policy object and policy applied to this backup item.
  final pulumi.Input<String?>? recoveryModel,

  /// Number of backup copies available for this backup item.
  final pulumi.Input<int?>? recoveryPointCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newestRecoveryPointInArchive': ?newestRecoveryPointInArchive,
      'oldestRecoveryPoint': ?oldestRecoveryPoint,
      'oldestRecoveryPointInArchive': ?oldestRecoveryPointInArchive,
      'oldestRecoveryPointInVault': ?oldestRecoveryPointInVault,
      'policyState': ?policyState,
      'recoveryModel': ?recoveryModel,
      'recoveryPointCount': ?recoveryPointCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newestRecoveryPointInArchive: pulumi.decodeOptionalInput(
        map['newestRecoveryPointInArchive'],
        pulumi.decodeString,
      ),
      oldestRecoveryPoint: pulumi.decodeOptionalInput(
        map['oldestRecoveryPoint'],
        pulumi.decodeString,
      ),
      oldestRecoveryPointInArchive: pulumi.decodeOptionalInput(
        map['oldestRecoveryPointInArchive'],
        pulumi.decodeString,
      ),
      oldestRecoveryPointInVault: pulumi.decodeOptionalInput(
        map['oldestRecoveryPointInVault'],
        pulumi.decodeString,
      ),
      policyState: pulumi.decodeOptionalInput(
        map['policyState'],
        pulumi.decodeString,
      ),
      recoveryModel: pulumi.decodeOptionalInput(
        map['recoveryModel'],
        pulumi.decodeString,
      ),
      recoveryPointCount: pulumi.decodeOptionalInput(
        map['recoveryPointCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
