// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_protection_policy_response.dart';

/// Azure VM (Mercury) workload-specific backup policy.
class const GenericProtectionPolicyResponse({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'GenericProtectionPolicy'.
  required final pulumi.Input<String> backupManagementType,

  /// Name of this policy's fabric.
  final pulumi.Input<String?>? fabricName,

  /// Number of items associated with this policy.
  final pulumi.Input<int?>? protectedItemsCount,

  /// ResourceGuard Operation Requests
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// List of sub-protection policies which includes schedule and retention
  final pulumi.Input<List<SubProtectionPolicyResponse>?>? subProtectionPolicy,

  /// TimeZone optional input as string. For example: TimeZone = "Pacific Standard Time".
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': backupManagementType,
      'fabricName': ?fabricName,
      'protectedItemsCount': ?protectedItemsCount,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'subProtectionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubProtectionPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            subProtectionPolicy,
            (value) =>
                pulumi.Input.encodeList<
                  SubProtectionPolicyResponse,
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
      fabricName: pulumi.decodeOptionalInput(
        map['fabricName'],
        pulumi.decodeString,
      ),
      protectedItemsCount: pulumi.decodeOptionalInput(
        map['protectedItemsCount'],
        pulumi.decodeInt,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subProtectionPolicy: pulumi.decodeOptionalInput(
        map['subProtectionPolicy'],
        (value) =>
            pulumi.decodeObjectList(value, SubProtectionPolicyResponse.fromMap),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
