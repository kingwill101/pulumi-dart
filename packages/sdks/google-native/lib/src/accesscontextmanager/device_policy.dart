// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_policy_allowed_device_management_levels_item.dart';
import 'device_policy_allowed_encryption_statuses_item.dart';
import 'os_constraint.dart';

/// `DevicePolicy` specifies device specific restrictions necessary to acquire a given access level. A `DevicePolicy` specifies requirements for requests from devices to be granted access levels, it does not do any enforcement on the device. `DevicePolicy` acts as an AND over all specified fields, and each repeated field is an OR over its elements. Any unset fields are ignored. For example, if the proto is { os_type : DESKTOP_WINDOWS, os_type : DESKTOP_LINUX, encryption_status: ENCRYPTED}, then the DevicePolicy will be true for requests originating from encrypted Linux desktops and encrypted Windows desktops.
class const DevicePolicy({
  /// Allowed device management levels, an empty list allows all management levels.
  final pulumi.Input<List<DevicePolicyAllowedDeviceManagementLevelsItem>?>?
  allowedDeviceManagementLevels,

  /// Allowed encryptions statuses, an empty list allows all statuses.
  final pulumi.Input<List<DevicePolicyAllowedEncryptionStatusesItem>?>?
  allowedEncryptionStatuses,

  /// Allowed OS versions, an empty list allows all types and all versions.
  final pulumi.Input<List<OsConstraint>?>? osConstraints,

  /// Whether the device needs to be approved by the customer admin.
  final pulumi.Input<bool?>? requireAdminApproval,

  /// Whether the device needs to be corp owned.
  final pulumi.Input<bool?>? requireCorpOwned,

  /// Whether or not screenlock is required for the DevicePolicy to be true. Defaults to `false`.
  final pulumi.Input<bool?>? requireScreenlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedDeviceManagementLevels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DevicePolicyAllowedDeviceManagementLevelsItem>,
            List<String>
          >(
            allowedDeviceManagementLevels,
            (value) =>
                pulumi.Input.encodeList<
                  DevicePolicyAllowedDeviceManagementLevelsItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'allowedEncryptionStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<DevicePolicyAllowedEncryptionStatusesItem>,
            List<String>
          >(
            allowedEncryptionStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  DevicePolicyAllowedEncryptionStatusesItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'osConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<OsConstraint>,
            List<Map<String, dynamic>>
          >(
            osConstraints,
            (value) =>
                pulumi.Input.encodeList<OsConstraint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'requireAdminApproval': ?requireAdminApproval,
      'requireCorpOwned': ?requireCorpOwned,
      'requireScreenlock': ?requireScreenlock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedDeviceManagementLevels: pulumi.decodeOptionalInput(
        map['allowedDeviceManagementLevels'],
        (value) => pulumi.decodeEnumList(
          value,
          DevicePolicyAllowedDeviceManagementLevelsItem.fromValue,
        ),
      ),
      allowedEncryptionStatuses: pulumi.decodeOptionalInput(
        map['allowedEncryptionStatuses'],
        (value) => pulumi.decodeEnumList(
          value,
          DevicePolicyAllowedEncryptionStatusesItem.fromValue,
        ),
      ),
      osConstraints: pulumi.decodeOptionalInput(
        map['osConstraints'],
        (value) => pulumi.decodeObjectList(value, OsConstraint.fromMap),
      ),
      requireAdminApproval: pulumi.decodeOptionalInput(
        map['requireAdminApproval'],
        pulumi.decodeBool,
      ),
      requireCorpOwned: pulumi.decodeOptionalInput(
        map['requireCorpOwned'],
        pulumi.decodeBool,
      ),
      requireScreenlock: pulumi.decodeOptionalInput(
        map['requireScreenlock'],
        pulumi.decodeBool,
      ),
    );
  }
}
