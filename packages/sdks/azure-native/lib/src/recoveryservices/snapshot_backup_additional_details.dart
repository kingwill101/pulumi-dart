// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_managed_identity_details.dart';

/// Snapshot Backup related fields for WorkloadType SaPHanaSystem
class const SnapshotBackupAdditionalDetails({
  final pulumi.Input<String?>? instantRPDetails,
  final pulumi.Input<int?>? instantRpRetentionRangeInDays,

  /// User assigned managed identity details
  final pulumi.Input<UserAssignedManagedIdentityDetails?>?
  userAssignedManagedIdentityDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instantRPDetails': ?instantRPDetails,
      'instantRpRetentionRangeInDays': ?instantRpRetentionRangeInDays,
      'userAssignedManagedIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            UserAssignedManagedIdentityDetails,
            Map<String, dynamic>
          >(userAssignedManagedIdentityDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instantRPDetails: pulumi.decodeOptionalInput(
        map['instantRPDetails'],
        pulumi.decodeString,
      ),
      instantRpRetentionRangeInDays: pulumi.decodeOptionalInput(
        map['instantRpRetentionRangeInDays'],
        pulumi.decodeInt,
      ),
      userAssignedManagedIdentityDetails: pulumi.decodeOptionalObjectInput(
        map['userAssignedManagedIdentityDetails'],
        UserAssignedManagedIdentityDetails.fromMap,
      ),
    );
  }
}
