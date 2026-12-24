// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_fsx_ontap_file_system_protocol_smb_mount_options.dart';

class const LocationFsxOntapFileSystemProtocolSmb({
  /// Fully qualified domain name of the Microsoft Active Directory (AD) that your storage virtual machine belongs to.
  final pulumi.Input<String?>? domain,

  /// Mount options that are available for DataSync to access an SMB location. See SMB Mount Options below.
  required final pulumi.Input<LocationFsxOntapFileSystemProtocolSmbMountOptions>
  mountOptions,

  /// Password of a user who has permission to access your SVM.
  required final pulumi.Input<String> password,

  /// Username that can mount the location and access the files, folders, and metadata that you need in the SVM.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'mountOptions':
          pulumi.Input.mapInputValue<
            LocationFsxOntapFileSystemProtocolSmbMountOptions,
            Map<String, dynamic>
          >(mountOptions, (value) => value.toMap()),
      'password': password,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      mountOptions: pulumi.decodeObjectInput(
        map['mountOptions'],
        LocationFsxOntapFileSystemProtocolSmbMountOptions.fromMap,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
