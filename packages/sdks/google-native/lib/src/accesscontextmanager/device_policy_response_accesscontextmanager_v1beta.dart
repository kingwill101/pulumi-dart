// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_constraint_response_accesscontextmanager_v1beta.dart';

/// `DevicePolicy` specifies device specific restrictions necessary to acquire a given access level. A `DevicePolicy` specifies requirements for requests from devices to be granted access levels, it does not do any enforcement on the device. `DevicePolicy` acts as an AND over all specified fields, and each repeated field is an OR over its elements. Any unset fields are ignored. For example, if the proto is { os_type : DESKTOP_WINDOWS, os_type : DESKTOP_LINUX, encryption_status: ENCRYPTED}, then the DevicePolicy will be true for requests originating from encrypted Linux desktops and encrypted Windows desktops.
class const DevicePolicyResponseAccesscontextmanagerV1beta({
  /// Allowed device management levels, an empty list allows all management levels.
  required final pulumi.Input<List<String>> allowedDeviceManagementLevels,

  /// Allowed encryptions statuses, an empty list allows all statuses.
  required final pulumi.Input<List<String>> allowedEncryptionStatuses,

  /// Allowed OS versions, an empty list allows all types and all versions.
  required final pulumi.Input<
    List<OsConstraintResponseAccesscontextmanagerV1beta>
  >
  osConstraints,

  /// Whether the device needs to be approved by the customer admin.
  required final pulumi.Input<bool> requireAdminApproval,

  /// Whether the device needs to be corp owned.
  required final pulumi.Input<bool> requireCorpOwned,

  /// Whether or not screenlock is required for the DevicePolicy to be true. Defaults to `false`.
  required final pulumi.Input<bool> requireScreenlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedDeviceManagementLevels': allowedDeviceManagementLevels,
      'allowedEncryptionStatuses': allowedEncryptionStatuses,
      'osConstraints':
          pulumi.Input.mapInputValue<
            List<OsConstraintResponseAccesscontextmanagerV1beta>,
            List<Map<String, dynamic>>
          >(
            osConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  OsConstraintResponseAccesscontextmanagerV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requireAdminApproval': requireAdminApproval,
      'requireCorpOwned': requireCorpOwned,
      'requireScreenlock': requireScreenlock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedDeviceManagementLevels: pulumi.decodeInput(
        map['allowedDeviceManagementLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedEncryptionStatuses: pulumi.decodeInput(
        map['allowedEncryptionStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osConstraints: pulumi.decodeInput(
        map['osConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          OsConstraintResponseAccesscontextmanagerV1beta.fromMap,
        ),
      ),
      requireAdminApproval: pulumi.decodeInput(
        map['requireAdminApproval'],
        pulumi.decodeBool,
      ),
      requireCorpOwned: pulumi.decodeInput(
        map['requireCorpOwned'],
        pulumi.decodeBool,
      ),
      requireScreenlock: pulumi.decodeInput(
        map['requireScreenlock'],
        pulumi.decodeBool,
      ),
    );
  }
}
