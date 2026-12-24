// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVolumeGroupSapHanaVolumeExportPolicyRule({
  /// A list of allowed clients IPv4 addresses.
  required final pulumi.Input<String> allowedClients,

  /// Is the NFSv3 protocol enabled?
  required final pulumi.Input<bool> nfsv3Enabled,

  /// Is the NFSv4.1 enabled?
  required final pulumi.Input<bool> nfsv41Enabled,

  /// Is root access permitted to this volume?
  required final pulumi.Input<bool> rootAccessEnabled,

  /// The index number of the rule.
  required final pulumi.Input<int> ruleIndex,

  /// Is the file system on unix read only?.
  required final pulumi.Input<bool> unixReadOnly,

  /// Is the file system on unix read and write?.
  required final pulumi.Input<bool> unixReadWrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClients': allowedClients,
      'nfsv3Enabled': nfsv3Enabled,
      'nfsv41Enabled': nfsv41Enabled,
      'rootAccessEnabled': rootAccessEnabled,
      'ruleIndex': ruleIndex,
      'unixReadOnly': unixReadOnly,
      'unixReadWrite': unixReadWrite,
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
      rootAccessEnabled: pulumi.decodeInput(
        map['rootAccessEnabled'],
        pulumi.decodeBool,
      ),
      ruleIndex: pulumi.decodeInput(map['ruleIndex'], pulumi.decodeInt),
      unixReadOnly: pulumi.decodeInput(map['unixReadOnly'], pulumi.decodeBool),
      unixReadWrite: pulumi.decodeInput(
        map['unixReadWrite'],
        pulumi.decodeBool,
      ),
    );
  }
}
