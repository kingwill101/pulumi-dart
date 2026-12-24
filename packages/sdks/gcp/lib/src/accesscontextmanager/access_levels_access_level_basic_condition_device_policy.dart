// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_levels_access_level_basic_condition_device_policy_os_constraint.dart';

class const AccessLevelsAccessLevelBasicConditionDevicePolicy({
  /// A list of allowed device management levels.
  /// An empty list allows all management levels.
  /// Each value may be one of: `MANAGEMENT_UNSPECIFIED`, `NONE`, `BASIC`, `COMPLETE`.
  final pulumi.Input<List<String>?>? allowedDeviceManagementLevels,

  /// A list of allowed encryptions statuses.
  /// An empty list allows all statuses.
  /// Each value may be one of: `ENCRYPTION_UNSPECIFIED`, `ENCRYPTION_UNSUPPORTED`, `UNENCRYPTED`, `ENCRYPTED`.
  final pulumi.Input<List<String>?>? allowedEncryptionStatuses,

  /// A list of allowed OS versions.
  /// An empty list allows all types and all versions.
  /// Structure is documented below.
  final pulumi.Input<
    List<AccessLevelsAccessLevelBasicConditionDevicePolicyOsConstraint>?
  >?
  osConstraints,

  /// Whether the device needs to be approved by the customer admin.
  final pulumi.Input<bool?>? requireAdminApproval,

  /// Whether the device needs to be corp owned.
  final pulumi.Input<bool?>? requireCorpOwned,

  /// Whether or not screenlock is required for the DevicePolicy
  /// to be true. Defaults to false.
  final pulumi.Input<bool?>? requireScreenLock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedDeviceManagementLevels': ?allowedDeviceManagementLevels,
      'allowedEncryptionStatuses': ?allowedEncryptionStatuses,
      'osConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessLevelsAccessLevelBasicConditionDevicePolicyOsConstraint>,
            List<Map<String, dynamic>>
          >(
            osConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  AccessLevelsAccessLevelBasicConditionDevicePolicyOsConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requireAdminApproval': ?requireAdminApproval,
      'requireCorpOwned': ?requireCorpOwned,
      'requireScreenLock': ?requireScreenLock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedDeviceManagementLevels: pulumi.decodeOptionalInput(
        map['allowedDeviceManagementLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedEncryptionStatuses: pulumi.decodeOptionalInput(
        map['allowedEncryptionStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osConstraints: pulumi.decodeOptionalInput(
        map['osConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessLevelsAccessLevelBasicConditionDevicePolicyOsConstraint.fromMap,
        ),
      ),
      requireAdminApproval: pulumi.decodeOptionalInput(
        map['requireAdminApproval'],
        pulumi.decodeBool,
      ),
      requireCorpOwned: pulumi.decodeOptionalInput(
        map['requireCorpOwned'],
        pulumi.decodeBool,
      ),
      requireScreenLock: pulumi.decodeOptionalInput(
        map['requireScreenLock'],
        pulumi.decodeBool,
      ),
    );
  }
}
