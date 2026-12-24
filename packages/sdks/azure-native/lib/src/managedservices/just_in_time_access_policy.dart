// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'eligible_approver.dart';

/// Just-in-time access policy setting.
class JustInTimeAccessPolicy {
  /// The list of managedByTenant approvers for the eligible authorization.
  final pulumi.Input<List<EligibleApprover>?>? managedByTenantApprovers;

  /// The maximum access duration in ISO 8601 format for just-in-time access requests.
  final pulumi.Input<String?>? maximumActivationDuration;

  /// The multi-factor authorization provider to be used for just-in-time access requests.
  final pulumi.Input<dynamic> multiFactorAuthProvider;

  /// Creates a new [JustInTimeAccessPolicy].
  /// [managedByTenantApprovers] The list of managedByTenant approvers for the eligible authorization.
  /// [maximumActivationDuration] The maximum access duration in ISO 8601 format for just-in-time access requests.
  /// [multiFactorAuthProvider] The multi-factor authorization provider to be used for just-in-time access requests.
  new({
    this.managedByTenantApprovers,
    pulumi.Input<String?>? maximumActivationDuration,
    pulumi.Input<dynamic>? multiFactorAuthProvider,
  }) : maximumActivationDuration =
           maximumActivationDuration ?? pulumi.Input.fromValue('PT8H'),
       multiFactorAuthProvider =
           multiFactorAuthProvider ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedByTenantApprovers':
          ?pulumi.Input.mapOptionalInputValue<
            List<EligibleApprover>,
            List<Map<String, dynamic>>
          >(
            managedByTenantApprovers,
            (value) =>
                pulumi.Input.encodeList<EligibleApprover, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'maximumActivationDuration': ?maximumActivationDuration,
      'multiFactorAuthProvider': multiFactorAuthProvider,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedByTenantApprovers: pulumi.decodeOptionalInput(
        map['managedByTenantApprovers'],
        (value) => pulumi.decodeObjectList(value, EligibleApprover.fromMap),
      ),
      maximumActivationDuration: pulumi.decodeOptionalInput(
        map['maximumActivationDuration'],
        pulumi.decodeString,
      ),
      multiFactorAuthProvider: pulumi.decodeInput(
        map['multiFactorAuthProvider'],
        (value) => value,
      ),
    );
  }
}
