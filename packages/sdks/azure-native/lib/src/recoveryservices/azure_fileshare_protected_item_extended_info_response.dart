// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information about Azure File Share backup item.
class const AzureFileshareProtectedItemExtendedInfoResponse({
  /// The oldest backup copy available for this item in the service.
  final pulumi.Input<String?>? oldestRecoveryPoint,

  /// Indicates consistency of policy object and policy applied to this backup item.
  final pulumi.Input<String?>? policyState,

  /// Number of available backup copies associated with this backup item.
  final pulumi.Input<int?>? recoveryPointCount,

  /// Indicates the state of this resource. Possible values are from enum ResourceState {Invalid, Active, SoftDeleted, Deleted}
  required final pulumi.Input<String> resourceState,

  /// The resource state sync time for this backup item.
  required final pulumi.Input<String> resourceStateSyncTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oldestRecoveryPoint': ?oldestRecoveryPoint,
      'policyState': ?policyState,
      'recoveryPointCount': ?recoveryPointCount,
      'resourceState': resourceState,
      'resourceStateSyncTime': resourceStateSyncTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oldestRecoveryPoint: pulumi.decodeOptionalInput(
        map['oldestRecoveryPoint'],
        pulumi.decodeString,
      ),
      policyState: pulumi.decodeOptionalInput(
        map['policyState'],
        pulumi.decodeString,
      ),
      recoveryPointCount: pulumi.decodeOptionalInput(
        map['recoveryPointCount'],
        pulumi.decodeInt,
      ),
      resourceState: pulumi.decodeInput(
        map['resourceState'],
        pulumi.decodeString,
      ),
      resourceStateSyncTime: pulumi.decodeInput(
        map['resourceStateSyncTime'],
        pulumi.decodeString,
      ),
    );
  }
}
