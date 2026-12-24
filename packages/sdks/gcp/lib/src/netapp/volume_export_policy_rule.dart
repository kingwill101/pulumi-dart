// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeExportPolicyRule({
  /// Defines the access type for clients matching the `allowedClients` specification.
  /// Possible values are: `READ_ONLY`, `READ_WRITE`, `READ_NONE`.
  final pulumi.Input<String?>? accessType,

  /// Defines the client ingress specification (allowed clients) as a comma separated list with IPv4 CIDRs or IPv4 host addresses.
  final pulumi.Input<String?>? allowedClients,

  /// An integer representing the anonymous user ID. Range is 0 to 4294967295. Required when `squashMode` is `ALL_SQUASH`.
  final pulumi.Input<int?>? anonUid,

  /// If enabled, the root user (UID = 0) of the specified clients doesn't get mapped to nobody (UID = 65534). This is also known as no_root_squash.
  /// Use either squashMode or has_root_access, but never both at the same time. These parameters are mutually exclusive.
  final pulumi.Input<String?>? hasRootAccess,

  /// If enabled (true) the rule defines a read only access for clients matching the 'allowedClients' specification. It enables nfs clients to mount using 'authentication' kerberos security mode.
  final pulumi.Input<bool?>? kerberos5ReadOnly,

  /// If enabled (true) the rule defines read and write access for clients matching the 'allowedClients' specification. It enables nfs clients to mount using 'authentication' kerberos security mode. The 'kerberos5ReadOnly' value is ignored if this is enabled.
  final pulumi.Input<bool?>? kerberos5ReadWrite,

  /// If enabled (true) the rule defines a read only access for clients matching the 'allowedClients' specification. It enables nfs clients to mount using 'integrity' kerberos security mode.
  final pulumi.Input<bool?>? kerberos5iReadOnly,

  /// If enabled (true) the rule defines read and write access for clients matching the 'allowedClients' specification. It enables nfs clients to mount using 'integrity' kerberos security mode. The 'kerberos5iReadOnly' value is ignored if this is enabled.
  final pulumi.Input<bool?>? kerberos5iReadWrite,

  /// If enabled (true) the rule defines a read only access for clients matching the 'allowedClients' specification. It enables nfs clients to mount using 'privacy' kerberos security mode.
  final pulumi.Input<bool?>? kerberos5pReadOnly,

  /// If enabled (true) the rule defines read and write access for clients matching the 'allowedClients' specification. It enables nfs clients to mount using 'privacy' kerberos security mode. The 'kerberos5pReadOnly' value is ignored if this is enabled.
  final pulumi.Input<bool?>? kerberos5pReadWrite,

  /// Enable to apply the export rule to NFSV3 clients.
  final pulumi.Input<bool?>? nfsv3,

  /// Enable to apply the export rule to NFSV4.1 clients.
  final pulumi.Input<bool?>? nfsv4,

  /// SquashMode defines how remote user privileges are restricted when accessing an NFS export. It controls how the user identities (like root) are mapped to anonymous users to limit access and enforce security.
  /// Use either squashMode or has_root_access, but never both at the same time. These parameters are mutually exclusive.
  /// Possible values are: `SQUASH_MODE_UNSPECIFIED`, `NO_ROOT_SQUASH`, `ROOT_SQUASH`, `ALL_SQUASH`.
  final pulumi.Input<String?>? squashMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType': ?accessType,
      'allowedClients': ?allowedClients,
      'anonUid': ?anonUid,
      'hasRootAccess': ?hasRootAccess,
      'kerberos5ReadOnly': ?kerberos5ReadOnly,
      'kerberos5ReadWrite': ?kerberos5ReadWrite,
      'kerberos5iReadOnly': ?kerberos5iReadOnly,
      'kerberos5iReadWrite': ?kerberos5iReadWrite,
      'kerberos5pReadOnly': ?kerberos5pReadOnly,
      'kerberos5pReadWrite': ?kerberos5pReadWrite,
      'nfsv3': ?nfsv3,
      'nfsv4': ?nfsv4,
      'squashMode': ?squashMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeOptionalInput(
        map['accessType'],
        pulumi.decodeString,
      ),
      allowedClients: pulumi.decodeOptionalInput(
        map['allowedClients'],
        pulumi.decodeString,
      ),
      anonUid: pulumi.decodeOptionalInput(map['anonUid'], pulumi.decodeInt),
      hasRootAccess: pulumi.decodeOptionalInput(
        map['hasRootAccess'],
        pulumi.decodeString,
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
      nfsv4: pulumi.decodeOptionalInput(map['nfsv4'], pulumi.decodeBool),
      squashMode: pulumi.decodeOptionalInput(
        map['squashMode'],
        pulumi.decodeString,
      ),
    );
  }
}
