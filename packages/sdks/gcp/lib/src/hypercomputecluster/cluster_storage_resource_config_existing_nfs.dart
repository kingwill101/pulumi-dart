// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStorageResourceConfigExistingNfs({
  /// Options to mount the NFS share, as expected by fsMntops field in fstab(5),
  /// for example: "rw,vers=4.1,nconnect=2,noatime".
  final pulumi.Input<String?>? mountOptions,

  /// Remote mount path of the NFS share.
  required final pulumi.Input<String> remoteMount,

  /// Server IP address of the NFS share.
  required final pulumi.Input<String> serverIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountOptions': ?mountOptions,
      'remoteMount': remoteMount,
      'serverIpAddress': serverIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        pulumi.decodeString,
      ),
      remoteMount: pulumi.decodeInput(map['remoteMount'], pulumi.decodeString),
      serverIpAddress: pulumi.decodeInput(
        map['serverIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
