// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_managed_identity_details_response.dart';

/// Snapshot Backup related fields for WorkloadType SaPHanaSystem
class const SnapshotBackupAdditionalDetailsResponse({
  final pulumi.Input<String?>? instantRPDetails,
  final pulumi.Input<int?>? instantRpRetentionRangeInDays,

  /// User assigned managed identity details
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
