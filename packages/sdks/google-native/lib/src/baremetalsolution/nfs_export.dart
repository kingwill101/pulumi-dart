// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_export_permissions.dart';

/// A NFS export entry.
class const NfsExport({
  /// Allow dev flag in NfsShare AllowedClientsRequest.
  final pulumi.Input<bool?>? allowDev,

  /// Allow the setuid flag.
  final pulumi.Input<bool?>? allowSuid,

  /// A CIDR range.
  final pulumi.Input<String?>? cidr,

  /// Either a single machine, identified by an ID, or a comma-separated list of machine IDs.
  final pulumi.Input<String?>? machineId,

  /// Network to use to publish the export.
  final pulumi.Input<String?>? networkId,

  /// Disable root squashing, which is a feature of NFS. Root squash is a special mapping of the remote superuser (root) identity when using identity authentication.
  final pulumi.Input<bool?>? noRootSquash,

  /// Export permissions.
  final pulumi.Input<NfsExportPermissions?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDev': ?allowDev,
      'allowSuid': ?allowSuid,
      'cidr': ?cidr,
      'machineId': ?machineId,
      'networkId': ?networkId,
      'noRootSquash': ?noRootSquash,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<NfsExportPermissions, String>(
            permissions,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDev: pulumi.decodeOptionalInput(map['allowDev'], pulumi.decodeBool),
      allowSuid: pulumi.decodeOptionalInput(
        map['allowSuid'],
        pulumi.decodeBool,
      ),
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      machineId: pulumi.decodeOptionalInput(
        map['machineId'],
        pulumi.decodeString,
      ),
      networkId: pulumi.decodeOptionalInput(
        map['networkId'],
        pulumi.decodeString,
      ),
      noRootSquash: pulumi.decodeOptionalInput(
        map['noRootSquash'],
        pulumi.decodeBool,
      ),
      permissions: pulumi.decodeEnumOptionalInput(
        map['permissions'],
        NfsExportPermissions.fromValue,
      ),
    );
  }
}
