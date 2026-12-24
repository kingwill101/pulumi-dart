// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeGroupSapHanaVolumeExportPolicyRule({
  /// A comma-sperated list of allowed client IPv4 addresses.
  required final pulumi.Input<String> allowedClients,

  /// Enables NFSv3. Please note that this cannot be enabled if volume has NFSv4.1 as its protocol.
  required final pulumi.Input<bool> nfsv3Enabled,

  /// Enables NFSv4.1. Please note that this cannot be enabled if volume has NFSv3 as its protocol.
  required final pulumi.Input<bool> nfsv41Enabled,

  /// Is root access permitted to this volume? Defaults to `true`.
  final pulumi.Input<bool?>? rootAccessEnabled,

  /// The index number of the rule, must start at 1 and maximum 5.
  required final pulumi.Input<int> ruleIndex,

  /// Is the file system on unix read only? Defaults to `false.
  final pulumi.Input<bool?>? unixReadOnly,

  /// Is the file system on unix read and write? Defaults to `true`.
  final pulumi.Input<bool?>? unixReadWrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClients': allowedClients,
      'nfsv3Enabled': nfsv3Enabled,
      'nfsv41Enabled': nfsv41Enabled,
      'rootAccessEnabled': ?rootAccessEnabled,
      'ruleIndex': ruleIndex,
      'unixReadOnly': ?unixReadOnly,
      'unixReadWrite': ?unixReadWrite,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedClients: pulumi.decodeInput(
        map['allowedClients'],
        pulumi.decodeString,
      ),
      nfsv3Enabled: pulumi.decodeInput(map['nfsv3Enabled'], pulumi.decodeBool),
      nfsv41Enabled: pulumi.decodeInput(
        map['nfsv41Enabled'],
        pulumi.decodeBool,
      ),
      rootAccessEnabled: pulumi.decodeOptionalInput(
        map['rootAccessEnabled'],
        pulumi.decodeBool,
      ),
      ruleIndex: pulumi.decodeInput(map['ruleIndex'], pulumi.decodeInt),
      unixReadOnly: pulumi.decodeOptionalInput(
        map['unixReadOnly'],
        pulumi.decodeBool,
      ),
      unixReadWrite: pulumi.decodeOptionalInput(
        map['unixReadWrite'],
        pulumi.decodeBool,
      ),
    );
  }
}
