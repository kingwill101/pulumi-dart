// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A NFS export entry.
class const NfsExportResponse({
  /// Allow dev flag in NfsShare AllowedClientsRequest.
  required final pulumi.Input<bool> allowDev,

  /// Allow the setuid flag.
  required final pulumi.Input<bool> allowSuid,

  /// A CIDR range.
  required final pulumi.Input<String> cidr,

  /// Either a single machine, identified by an ID, or a comma-separated list of machine IDs.
  required final pulumi.Input<String> machineId,

  /// Network to use to publish the export.
  required final pulumi.Input<String> networkId,

  /// Disable root squashing, which is a feature of NFS. Root squash is a special mapping of the remote superuser (root) identity when using identity authentication.
  required final pulumi.Input<bool> noRootSquash,

  /// Export permissions.
  required final pulumi.Input<String> permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDev': allowDev,
      'allowSuid': allowSuid,
      'cidr': cidr,
      'machineId': machineId,
      'networkId': networkId,
      'noRootSquash': noRootSquash,
      'permissions': permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDev: pulumi.decodeInput(map['allowDev'], pulumi.decodeBool),
      allowSuid: pulumi.decodeInput(map['allowSuid'], pulumi.decodeBool),
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      machineId: pulumi.decodeInput(map['machineId'], pulumi.decodeString),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeString),
      noRootSquash: pulumi.decodeInput(map['noRootSquash'], pulumi.decodeBool),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
    );
  }
}
