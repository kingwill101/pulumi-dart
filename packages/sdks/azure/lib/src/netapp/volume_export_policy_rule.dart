// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeExportPolicyRule({
  /// A list of allowed clients IPv4 addresses.
  required final pulumi.Input<List<String>> allowedClients,

  /// Is Kerberos 5 read-only access permitted to this volume?
  final pulumi.Input<bool?>? kerberos5ReadOnlyEnabled,

  /// Is Kerberos 5 read/write permitted to this volume?
  final pulumi.Input<bool?>? kerberos5ReadWriteEnabled,

  /// Is Kerberos 5i read-only permitted to this volume?
  final pulumi.Input<bool?>? kerberos5iReadOnlyEnabled,

  /// Is Kerberos 5i read/write permitted to this volume?
  final pulumi.Input<bool?>? kerberos5iReadWriteEnabled,

  /// Is Kerberos 5p read-only permitted to this volume?
  final pulumi.Input<bool?>? kerberos5pReadOnlyEnabled,

  /// Is Kerberos 5p read/write permitted to this volume?
  final pulumi.Input<bool?>? kerberos5pReadWriteEnabled,

  /// A list of allowed protocols. Valid values include `CIFS`, `NFSv3`, or `NFSv4.1`. Only a single element is supported at this time. This replaces the previous arguments: `cifsEnabled`, `nfsv3Enabled` and `nfsv4Enabled`.
  final pulumi.Input<String?>? protocol,
  final pulumi.Input<String?>? protocolsEnabled,

  /// Is root access permitted to this volume?
  final pulumi.Input<bool?>? rootAccessEnabled,

  /// The index number of the rule.
  required final pulumi.Input<int> ruleIndex,

  /// Is the file system on unix read only?
  final pulumi.Input<bool?>? unixReadOnly,

  /// Is the file system on unix read and write?
  final pulumi.Input<bool?>? unixReadWrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClients': allowedClients,
      'kerberos5ReadOnlyEnabled': ?kerberos5ReadOnlyEnabled,
      'kerberos5ReadWriteEnabled': ?kerberos5ReadWriteEnabled,
      'kerberos5iReadOnlyEnabled': ?kerberos5iReadOnlyEnabled,
      'kerberos5iReadWriteEnabled': ?kerberos5iReadWriteEnabled,
      'kerberos5pReadOnlyEnabled': ?kerberos5pReadOnlyEnabled,
      'kerberos5pReadWriteEnabled': ?kerberos5pReadWriteEnabled,
      'protocol': ?protocol,
      'protocolsEnabled': ?protocolsEnabled,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kerberos5ReadOnlyEnabled: pulumi.decodeOptionalInput(
        map['kerberos5ReadOnlyEnabled'],
        pulumi.decodeBool,
      ),
      kerberos5ReadWriteEnabled: pulumi.decodeOptionalInput(
        map['kerberos5ReadWriteEnabled'],
        pulumi.decodeBool,
      ),
      kerberos5iReadOnlyEnabled: pulumi.decodeOptionalInput(
        map['kerberos5iReadOnlyEnabled'],
        pulumi.decodeBool,
      ),
      kerberos5iReadWriteEnabled: pulumi.decodeOptionalInput(
        map['kerberos5iReadWriteEnabled'],
        pulumi.decodeBool,
      ),
      kerberos5pReadOnlyEnabled: pulumi.decodeOptionalInput(
        map['kerberos5pReadOnlyEnabled'],
        pulumi.decodeBool,
      ),
      kerberos5pReadWriteEnabled: pulumi.decodeOptionalInput(
        map['kerberos5pReadWriteEnabled'],
        pulumi.decodeBool,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      protocolsEnabled: pulumi.decodeOptionalInput(
        map['protocolsEnabled'],
        pulumi.decodeString,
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
