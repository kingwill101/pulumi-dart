// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_policy_allowed_device_management_levels_item_accesscontextmanager_v1beta.dart';
import 'device_policy_allowed_encryption_statuses_item_accesscontextmanager_v1beta.dart';
import 'os_constraint_accesscontextmanager_v1beta.dart';

/// `DevicePolicy` specifies device specific restrictions necessary to acquire a given access level. A `DevicePolicy` specifies requirements for requests from devices to be granted access levels, it does not do any enforcement on the device. `DevicePolicy` acts as an AND over all specified fields, and each repeated field is an OR over its elements. Any unset fields are ignored. For example, if the proto is { os_type : DESKTOP_WINDOWS, os_type : DESKTOP_LINUX, encryption_status: ENCRYPTED}, then the DevicePolicy will be true for requests originating from encrypted Linux desktops and encrypted Windows desktops.
class const DevicePolicyAccesscontextmanagerV1beta({
  /// Allowed device management levels, an empty list allows all management levels.
  final pulumi.Input<
    List<
      DevicePolicyAllowedDeviceManagementLevelsItemAccesscontextmanagerV1beta
    >?
  >?
  allowedDeviceManagementLevels,

  /// Allowed encryptions statuses, an empty list allows all statuses.
  final pulumi.Input<
    List<DevicePolicyAllowedEncryptionStatusesItemAccesscontextmanagerV1beta>?
  >?
  allowedEncryptionStatuses,

  /// Allowed OS versions, an empty list allows all types and all versions.
  final pulumi.Input<List<OsConstraintAccesscontextmanagerV1beta>?>?
  osConstraints,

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
            List<
              DevicePolicyAllowedDeviceManagementLevelsItemAccesscontextmanagerV1beta
            >,
            List<String>
          >(
            allowedDeviceManagementLevels,
            (value) =>
                pulumi.Input.encodeList<
                  DevicePolicyAllowedDeviceManagementLevelsItemAccesscontextmanagerV1beta,
                  String
                >(value, (value) => value.wireValue),
          ),
      'allowedEncryptionStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DevicePolicyAllowedEncryptionStatusesItemAccesscontextmanagerV1beta
            >,
            List<String>
          >(
            allowedEncryptionStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  DevicePolicyAllowedEncryptionStatusesItemAccesscontextmanagerV1beta,
                  String
                >(value, (value) => value.wireValue),
          ),
      'osConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<OsConstraintAccesscontextmanagerV1beta>,
            List<Map<String, dynamic>>
          >(
            osConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  OsConstraintAccesscontextmanagerV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
          DevicePolicyAllowedDeviceManagementLevelsItemAccesscontextmanagerV1beta
              .fromValue,
        ),
      ),
      allowedEncryptionStatuses: pulumi.decodeOptionalInput(
        map['allowedEncryptionStatuses'],
        (value) => pulumi.decodeEnumList(
          value,
          DevicePolicyAllowedEncryptionStatusesItemAccesscontextmanagerV1beta
              .fromValue,
        ),
      ),
      osConstraints: pulumi.decodeOptionalInput(
        map['osConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          OsConstraintAccesscontextmanagerV1beta.fromMap,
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
      requireScreenlock: pulumi.decodeOptionalInput(
        map['requireScreenlock'],
        pulumi.decodeBool,
      ),
    );
  }
}
