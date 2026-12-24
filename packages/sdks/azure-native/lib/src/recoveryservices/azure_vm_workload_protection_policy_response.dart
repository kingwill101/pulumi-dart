// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings_response.dart';
import 'sub_protection_policy_response.dart';

/// Azure VM (Mercury) workload-specific backup policy.
class const AzureVmWorkloadProtectionPolicyResponse({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'AzureWorkload'.
  required final pulumi.Input<String> backupManagementType,

  /// Fix the policy inconsistency
  final pulumi.Input<bool?>? makePolicyConsistent,

  /// Number of items associated with this policy.
  final pulumi.Input<int?>? protectedItemsCount,

  /// ResourceGuard Operation Requests
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Common settings for the backup management
  final pulumi.Input<SettingsResponse?>? settings,

  /// List of sub-protection policies which includes schedule and retention
  final pulumi.Input<List<SubProtectionPolicyResponse>?>? subProtectionPolicy,

  /// Type of workload for the backup management
  final pulumi.Input<String?>? workLoadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': backupManagementType,
      'makePolicyConsistent': ?makePolicyConsistent,
      'protectedItemsCount': ?protectedItemsCount,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsResponse,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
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
      'workLoadType': ?workLoadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      makePolicyConsistent: pulumi.decodeOptionalInput(
        map['makePolicyConsistent'],
        pulumi.decodeBool,
      ),
      protectedItemsCount: pulumi.decodeOptionalInput(
        map['protectedItemsCount'],
        pulumi.decodeInt,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        SettingsResponse.fromMap,
      ),
      subProtectionPolicy: pulumi.decodeOptionalInput(
        map['subProtectionPolicy'],
        (value) =>
            pulumi.decodeObjectList(value, SubProtectionPolicyResponse.fromMap),
      ),
      workLoadType: pulumi.decodeOptionalInput(
        map['workLoadType'],
        pulumi.decodeString,
      ),
    );
  }
}
