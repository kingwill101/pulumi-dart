// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_fsx_ontap_file_system_protocol_nfs.dart';
import 'location_fsx_ontap_file_system_protocol_smb.dart';

class const LocationFsxOntapFileSystemProtocol({
  /// Network File System (NFS) protocol that DataSync uses to access your FSx ONTAP file system. See NFS below.
  final pulumi.Input<LocationFsxOntapFileSystemProtocolNfs?>? nfs,

  /// Server Message Block (SMB) protocol that DataSync uses to access your FSx ONTAP file system. See SMB below.
  final pulumi.Input<LocationFsxOntapFileSystemProtocolSmb?>? smb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nfs':
          ?pulumi.Input.mapOptionalInputValue<
            LocationFsxOntapFileSystemProtocolNfs,
            Map<String, dynamic>
          >(nfs, (value) => value.toMap()),
      'smb':
          ?pulumi.Input.mapOptionalInputValue<
            LocationFsxOntapFileSystemProtocolSmb,
            Map<String, dynamic>
          >(smb, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nfs: pulumi.decodeOptionalObjectInput(
        map['nfs'],
        LocationFsxOntapFileSystemProtocolNfs.fromMap,
      ),
      smb: pulumi.decodeOptionalObjectInput(
        map['smb'],
        LocationFsxOntapFileSystemProtocolSmb.fromMap,
      ),
    );
  }
}
