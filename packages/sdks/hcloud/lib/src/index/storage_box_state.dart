// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_box_access_settings.dart';
import 'storage_box_snapshot_plan.dart';

/// Input properties used for looking up and filtering StorageBox resources.
class const StorageBoxState({
  /// Access settings of the Storage Box.
  final pulumi.Input<StorageBoxAccessSettings?>? accessSettings,

  /// Prevent the Storage Box from being accidentally deleted outside of Terraform.
  final pulumi.Input<bool?>? deleteProtection,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Location.
  final pulumi.Input<String?>? location,

  /// Name of the Storage Box.
  final pulumi.Input<String?>? name,

  /// Password of the Storage Box. For more details, see the [Storage Boxes password policy](https://docs.hetzner.cloud/reference/hetzner#storage-boxes-password-policy).
  final pulumi.Input<String?>? password,

  /// FQDN of the Storage Box.
  final pulumi.Input<String?>? server,

  /// Details of the active snapshot plan.
  final pulumi.Input<StorageBoxSnapshotPlan?>? snapshotPlan,

  /// SSH public keys in OpenSSH format to inject into the Storage Box. It is not possible to update the SSH Keys through the API, so changing this attribute forces a replace of the Storage Box.
  final pulumi.Input<List<String>?>? sshKeys,

  /// Name of the Storage Box Type.
  final pulumi.Input<String?>? storageBoxType,

  /// Host system of the Storage Box.
  final pulumi.Input<String?>? system,

  /// Primary username of the Storage Box.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StorageBoxAccessSettings,
            Map<String, dynamic>
          >(accessSettings, (value) => value.toMap()),
      'deleteProtection': ?deleteProtection,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'password': ?password,
      'server': ?server,
      'snapshotPlan':
          ?pulumi.Input.mapOptionalInputValue<
            StorageBoxSnapshotPlan,
            Map<String, dynamic>
          >(snapshotPlan, (value) => value.toMap()),
      'sshKeys': ?sshKeys,
      'storageBoxType': ?storageBoxType,
      'system': ?system,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessSettings: pulumi.decodeOptionalObjectInput(
        map['accessSettings'],
        StorageBoxAccessSettings.fromMap,
      ),
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
      snapshotPlan: pulumi.decodeOptionalObjectInput(
        map['snapshotPlan'],
        StorageBoxSnapshotPlan.fromMap,
      ),
      sshKeys: pulumi.decodeOptionalInput(
        map['sshKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageBoxType: pulumi.decodeOptionalInput(
        map['storageBoxType'],
        pulumi.decodeString,
      ),
      system: pulumi.decodeOptionalInput(map['system'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
