// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity_response.dart';

/// RecoveryPlan properties.
class const RecoveryPlanPropertiesOfDrillResponse({
  /// Identity to use for RecoveryPlan operations.
  required final pulumi.Input<AssociatedIdentityResponse> identity,

  /// Recovery Orchestration plan associated with this Drill.
  required final pulumi.Input<String> recoveryPlanId,

  /// Excluded resource count in RecoveryPlan.
  required final pulumi.Input<int> recoveryPlanResourceExcludedCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          pulumi.Input.mapInputValue<
            AssociatedIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'recoveryPlanId': recoveryPlanId,
      'recoveryPlanResourceExcludedCount': recoveryPlanResourceExcludedCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AssociatedIdentityResponse.fromMap,
      ),
      recoveryPlanId: pulumi.decodeInput(
        map['recoveryPlanId'],
        pulumi.decodeString,
      ),
      recoveryPlanResourceExcludedCount: pulumi.decodeInput(
        map['recoveryPlanResourceExcludedCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
