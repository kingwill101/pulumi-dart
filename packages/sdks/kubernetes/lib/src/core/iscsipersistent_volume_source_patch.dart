// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_reference_patch.dart';

/// ISCSIPersistentVolumeSource represents an ISCSI disk. ISCSI volumes can only be mounted as read/write once. ISCSI volumes support ownership management and SELinux relabeling.
class const ISCSIPersistentVolumeSourcePatch({
  /// chapAuthDiscovery defines whether support iSCSI Discovery CHAP authentication
  final pulumi.Input<bool?>? chapAuthDiscovery,

  /// chapAuthSession defines whether support iSCSI Session CHAP authentication
  final pulumi.Input<bool?>? chapAuthSession,

  /// fsType is the filesystem type of the volume that you want to mount. Tip: Ensure that the filesystem type is supported by the host operating system. Examples: "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified. More info: https://kubernetes.io/docs/concepts/storage/volumes#iscsi
  final pulumi.Input<String?>? fsType,

  /// initiatorName is the custom iSCSI Initiator Name. If initiatorName is specified with iscsiInterface simultaneously, new iSCSI interface &lt;target portal&gt;:&lt;volume name&gt; will be created for the connection.
  final pulumi.Input<String?>? initiatorName,

  /// iqn is Target iSCSI Qualified Name.
  final pulumi.Input<String?>? iqn,

  /// iscsiInterface is the interface Name that uses an iSCSI transport. Defaults to 'default' (tcp).
  final pulumi.Input<String?>? iscsiInterface,

  /// lun is iSCSI Target Lun number.
  final pulumi.Input<int?>? lun,

  /// portals is the iSCSI Target Portal List. The Portal is either an IP or ip_addr:port if the port is other than default (typically TCP ports 860 and 3260).
  final pulumi.Input<List<String>?>? portals,

  /// readOnly here will force the ReadOnly setting in VolumeMounts. Defaults to false.
  final pulumi.Input<bool?>? readOnly,

  /// secretRef is the CHAP Secret for iSCSI target and initiator authentication
  final pulumi.Input<SecretReferencePatch?>? secretRef,

  /// targetPortal is iSCSI Target Portal. The Portal is either an IP or ip_addr:port if the port is other than default (typically TCP ports 860 and 3260).
  final pulumi.Input<String?>? targetPortal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chapAuthDiscovery': ?chapAuthDiscovery,
      'chapAuthSession': ?chapAuthSession,
      'fsType': ?fsType,
      'initiatorName': ?initiatorName,
      'iqn': ?iqn,
      'iscsiInterface': ?iscsiInterface,
      'lun': ?lun,
      'portals': ?portals,
      'readOnly': ?readOnly,
      'secretRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReferencePatch,
            Map<String, dynamic>
          >(secretRef, (value) => value.toMap()),
      'targetPortal': ?targetPortal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chapAuthDiscovery: pulumi.decodeOptionalInput(
        map['chapAuthDiscovery'],
        pulumi.decodeBool,
      ),
      chapAuthSession: pulumi.decodeOptionalInput(
        map['chapAuthSession'],
        pulumi.decodeBool,
      ),
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      initiatorName: pulumi.decodeOptionalInput(
        map['initiatorName'],
        pulumi.decodeString,
      ),
      iqn: pulumi.decodeOptionalInput(map['iqn'], pulumi.decodeString),
      iscsiInterface: pulumi.decodeOptionalInput(
        map['iscsiInterface'],
        pulumi.decodeString,
      ),
      lun: pulumi.decodeOptionalInput(map['lun'], pulumi.decodeInt),
      portals: pulumi.decodeOptionalInput(
        map['portals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      secretRef: pulumi.decodeOptionalObjectInput(
        map['secretRef'],
        SecretReferencePatch.fromMap,
      ),
      targetPortal: pulumi.decodeOptionalInput(
        map['targetPortal'],
        pulumi.decodeString,
      ),
    );
  }
}
