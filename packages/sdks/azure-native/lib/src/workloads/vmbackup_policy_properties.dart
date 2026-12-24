// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instant_rpadditional_details.dart';
import 'tiering_policy.dart';

/// Defines the policy properties for virtual machine backup.
class const VMBackupPolicyProperties({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'AzureIaasVM'.
  required final pulumi.Input<String> backupManagementType,

  /// Instant recovery point additional details.
  final pulumi.Input<InstantRPAdditionalDetails?>? instantRPDetails,

  /// Instant RP retention policy range in days
  final pulumi.Input<int?>? instantRpRetentionRangeInDays,

  /// The name of the VM Backup policy.
  required final pulumi.Input<String> name,

  /// The policy type.
  final pulumi.Input<dynamic>? policyType,

  /// Number of items associated with this policy.
  final pulumi.Input<int?>? protectedItemsCount,

  /// ResourceGuard Operation Requests
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Retention policy with the details on backup copy retention ranges.
  final pulumi.Input<dynamic>? retentionPolicy,

  /// Backup schedule specified as part of backup policy.
  final pulumi.Input<dynamic>? schedulePolicy,

  /// Tiering policy to automatically move RPs to another tier
  /// Key is Target Tier, defined in RecoveryPointTierType enum.
  /// Tiering policy specifies the criteria to move RP to the target tier.
  final pulumi.Input<Map<String, TieringPolicy>?>? tieringPolicy,

  /// Time zone optional input as string. For example: "Pacific Standard Time".
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': backupManagementType,
      'instantRPDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InstantRPAdditionalDetails,
            Map<String, dynamic>
          >(instantRPDetails, (value) => value.toMap()),
      'instantRpRetentionRangeInDays': ?instantRpRetentionRangeInDays,
      'name': name,
      'policyType': ?policyType,
      'protectedItemsCount': ?protectedItemsCount,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'retentionPolicy': ?retentionPolicy,
      'schedulePolicy': ?schedulePolicy,
      'tieringPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, TieringPolicy>,
            Map<String, Map<String, dynamic>>
          >(
            tieringPolicy,
            (value) =>
                pulumi.Input.encodeMapValues<
                  TieringPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      instantRPDetails: pulumi.decodeOptionalObjectInput(
        map['instantRPDetails'],
        InstantRPAdditionalDetails.fromMap,
      ),
      instantRpRetentionRangeInDays: pulumi.decodeOptionalInput(
        map['instantRpRetentionRangeInDays'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        (value) => value,
      ),
      protectedItemsCount: pulumi.decodeOptionalInput(
        map['protectedItemsCount'],
        pulumi.decodeInt,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retentionPolicy: pulumi.decodeOptionalInput(
        map['retentionPolicy'],
        (value) => value,
      ),
      schedulePolicy: pulumi.decodeOptionalInput(
        map['schedulePolicy'],
        (value) => value,
      ),
      tieringPolicy: pulumi.decodeOptionalInput(
        map['tieringPolicy'],
        (value) => pulumi.decodeObjectMap(value, TieringPolicy.fromMap),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
