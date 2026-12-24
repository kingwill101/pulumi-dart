// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_backup_additional_details_response.dart';
import 'tiering_policy_response.dart';

/// Sub-protection policy which includes schedule and retention
class const SubProtectionPolicyResponse({
  /// Type of backup policy type
  final pulumi.Input<String?>? policyType,

  /// Retention policy with the details on backup copy retention ranges.
  final pulumi.Input<dynamic>? retentionPolicy,

  /// Backup schedule specified as part of backup policy.
  final pulumi.Input<dynamic>? schedulePolicy,

  /// Snapshot Backup related fields for WorkloadType SaPHanaSystem
  final pulumi.Input<SnapshotBackupAdditionalDetailsResponse?>?
  snapshotBackupAdditionalDetails,

  /// Tiering policy to automatically move RPs to another tier.
  /// Key is Target Tier, defined in RecoveryPointTierType enum.
  /// Tiering policy specifies the criteria to move RP to the target tier.
  final pulumi.Input<Map<String, TieringPolicyResponse>?>? tieringPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyType': ?policyType,
      'retentionPolicy': ?retentionPolicy,
      'schedulePolicy': ?schedulePolicy,
      'snapshotBackupAdditionalDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotBackupAdditionalDetailsResponse,
            Map<String, dynamic>
          >(snapshotBackupAdditionalDetails, (value) => value.toMap()),
      'tieringPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, TieringPolicyResponse>,
            Map<String, Map<String, dynamic>>
          >(
            tieringPolicy,
            (value) =>
                pulumi.Input.encodeMapValues<
                  TieringPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
      ),
      retentionPolicy: pulumi.decodeOptionalInput(
        map['retentionPolicy'],
        (value) => value,
      ),
      schedulePolicy: pulumi.decodeOptionalInput(
        map['schedulePolicy'],
        (value) => value,
      ),
      snapshotBackupAdditionalDetails: pulumi.decodeOptionalObjectInput(
        map['snapshotBackupAdditionalDetails'],
        SnapshotBackupAdditionalDetailsResponse.fromMap,
      ),
      tieringPolicy: pulumi.decodeOptionalInput(
        map['tieringPolicy'],
        (value) => pulumi.decodeObjectMap(value, TieringPolicyResponse.fromMap),
      ),
    );
  }
}
