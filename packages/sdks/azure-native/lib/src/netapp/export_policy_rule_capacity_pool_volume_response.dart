// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume Export Policy Rule
class ExportPolicyRuleCapacityPoolVolumeResponse {
  /// Client ingress specification as comma separated string with IPv4 CIDRs, IPv4 host addresses and host names
  final pulumi.Input<String?>? allowedClients;

  /// This parameter specifies who is authorized to change the ownership of a file. restricted - Only root user can change the ownership of the file. unrestricted - Non-root users can change ownership of files that they own.
  final pulumi.Input<String?>? chownMode;

  /// Allows CIFS protocol
  final pulumi.Input<bool?>? cifs;

  /// Has root access to volume
  final pulumi.Input<bool?>? hasRootAccess;

  /// Kerberos5 Read only access. To be use with swagger version 2020-05-01 or later
  final pulumi.Input<bool?>? kerberos5ReadOnly;

  /// Kerberos5 Read and write access. To be use with swagger version 2020-05-01 or later
  final pulumi.Input<bool?>? kerberos5ReadWrite;

  /// Kerberos5i Read only access. To be use with swagger version 2020-05-01 or later
  final pulumi.Input<bool?>? kerberos5iReadOnly;

  /// Kerberos5i Read and write access. To be use with swagger version 2020-05-01 or later
  final pulumi.Input<bool?>? kerberos5iReadWrite;

  /// Kerberos5p Read only access. To be use with swagger version 2020-05-01 or later
  final pulumi.Input<bool?>? kerberos5pReadOnly;

  /// Kerberos5p Read and write access. To be use with swagger version 2020-05-01 or later
  final pulumi.Input<bool?>? kerberos5pReadWrite;

  /// Allows NFSv3 protocol. Enable only for NFSv3 type volumes
  final pulumi.Input<bool?>? nfsv3;

  /// Allows NFSv4.1 protocol. Enable only for NFSv4.1 type volumes
  final pulumi.Input<bool?>? nfsv41;

  /// Order index
  final pulumi.Input<int?>? ruleIndex;

  /// Read only access
  final pulumi.Input<bool?>? unixReadOnly;

  /// Read and write access
  final pulumi.Input<bool?>? unixReadWrite;

  /// Creates a new [ExportPolicyRuleCapacityPoolVolumeResponse].
  /// [allowedClients] Client ingress specification as comma separated string with IPv4 CIDRs, IPv4 host addresses and host names
  /// [chownMode] This parameter specifies who is authorized to change the ownership of a file. restricted - Only root user can change the ownership of the file. unrestricted - Non-root users can change ownership of files that they own.
  /// [cifs] Allows CIFS protocol
  /// [hasRootAccess] Has root access to volume
  /// [kerberos5ReadOnly] Kerberos5 Read only access. To be use with swagger version 2020-05-01 or later
  /// [kerberos5ReadWrite] Kerberos5 Read and write access. To be use with swagger version 2020-05-01 or later
  /// [kerberos5iReadOnly] Kerberos5i Read only access. To be use with swagger version 2020-05-01 or later
  /// [kerberos5iReadWrite] Kerberos5i Read and write access. To be use with swagger version 2020-05-01 or later
  /// [kerberos5pReadOnly] Kerberos5p Read only access. To be use with swagger version 2020-05-01 or later
  /// [kerberos5pReadWrite] Kerberos5p Read and write access. To be use with swagger version 2020-05-01 or later
  /// [nfsv3] Allows NFSv3 protocol. Enable only for NFSv3 type volumes
  /// [nfsv41] Allows NFSv4.1 protocol. Enable only for NFSv4.1 type volumes
  /// [ruleIndex] Order index
  /// [unixReadOnly] Read only access
  /// [unixReadWrite] Read and write access
  new({
    this.allowedClients,
    pulumi.Input<String?>? chownMode,
    this.cifs,
    pulumi.Input<bool?>? hasRootAccess,
    pulumi.Input<bool?>? kerberos5ReadOnly,
    pulumi.Input<bool?>? kerberos5ReadWrite,
    pulumi.Input<bool?>? kerberos5iReadOnly,
    pulumi.Input<bool?>? kerberos5iReadWrite,
    pulumi.Input<bool?>? kerberos5pReadOnly,
    pulumi.Input<bool?>? kerberos5pReadWrite,
    this.nfsv3,
    this.nfsv41,
    this.ruleIndex,
    this.unixReadOnly,
    this.unixReadWrite,
  }) : chownMode = chownMode ?? pulumi.Input.fromValue('Restricted'),
       hasRootAccess = hasRootAccess ?? pulumi.Input.fromValue(true),
       kerberos5ReadOnly = kerberos5ReadOnly ?? pulumi.Input.fromValue(false),
       kerberos5ReadWrite = kerberos5ReadWrite ?? pulumi.Input.fromValue(false),
       kerberos5iReadOnly = kerberos5iReadOnly ?? pulumi.Input.fromValue(false),
       kerberos5iReadWrite =
           kerberos5iReadWrite ?? pulumi.Input.fromValue(false),
       kerberos5pReadOnly = kerberos5pReadOnly ?? pulumi.Input.fromValue(false),
       kerberos5pReadWrite =
           kerberos5pReadWrite ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClients': ?allowedClients,
      'chownMode': ?chownMode,
      'cifs': ?cifs,
      'hasRootAccess': ?hasRootAccess,
      'kerberos5ReadOnly': ?kerberos5ReadOnly,
      'kerberos5ReadWrite': ?kerberos5ReadWrite,
      'kerberos5iReadOnly': ?kerberos5iReadOnly,
      'kerberos5iReadWrite': ?kerberos5iReadWrite,
      'kerberos5pReadOnly': ?kerberos5pReadOnly,
      'kerberos5pReadWrite': ?kerberos5pReadWrite,
      'nfsv3': ?nfsv3,
      'nfsv41': ?nfsv41,
      'ruleIndex': ?ruleIndex,
      'unixReadOnly': ?unixReadOnly,
      'unixReadWrite': ?unixReadWrite,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedClients: pulumi.decodeOptionalInput(
        map['allowedClients'],
        pulumi.decodeString,
      ),
      chownMode: pulumi.decodeOptionalInput(
        map['chownMode'],
        pulumi.decodeString,
      ),
      cifs: pulumi.decodeOptionalInput(map['cifs'], pulumi.decodeBool),
      hasRootAccess: pulumi.decodeOptionalInput(
        map['hasRootAccess'],
        pulumi.decodeBool,
      ),
      kerberos5ReadOnly: pulumi.decodeOptionalInput(
        map['kerberos5ReadOnly'],
        pulumi.decodeBool,
      ),
      kerberos5ReadWrite: pulumi.decodeOptionalInput(
        map['kerberos5ReadWrite'],
        pulumi.decodeBool,
      ),
      kerberos5iReadOnly: pulumi.decodeOptionalInput(
        map['kerberos5iReadOnly'],
        pulumi.decodeBool,
      ),
      kerberos5iReadWrite: pulumi.decodeOptionalInput(
        map['kerberos5iReadWrite'],
        pulumi.decodeBool,
      ),
      kerberos5pReadOnly: pulumi.decodeOptionalInput(
        map['kerberos5pReadOnly'],
        pulumi.decodeBool,
      ),
      kerberos5pReadWrite: pulumi.decodeOptionalInput(
        map['kerberos5pReadWrite'],
        pulumi.decodeBool,
      ),
      nfsv3: pulumi.decodeOptionalInput(map['nfsv3'], pulumi.decodeBool),
      nfsv41: pulumi.decodeOptionalInput(map['nfsv41'], pulumi.decodeBool),
      ruleIndex: pulumi.decodeOptionalInput(map['ruleIndex'], pulumi.decodeInt),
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
