// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_managed_identity_details_response.dart';

/// Snapshot Backup related fields for WorkloadType SAP Hana system
class const SnapshotBackupAdditionalDetailsResponse({
  /// Instant RP details for the snapshot.
  final pulumi.Input<String?>? instantRPDetails,

  /// Retention range for instant Rp in days.
  final pulumi.Input<int?>? instantRpRetentionRangeInDays,

  /// User Assigned managed identity details used for snapshot policy.
  final pulumi.Input<UserAssignedManagedIdentityDetailsResponse?>?
  userAssignedManagedIdentityDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instantRPDetails': ?instantRPDetails,
      'instantRpRetentionRangeInDays': ?instantRpRetentionRangeInDays,
      'userAssignedManagedIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            UserAssignedManagedIdentityDetailsResponse,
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
        UserAssignedManagedIdentityDetailsResponse.fromMap,
      ),
    );
  }
}
