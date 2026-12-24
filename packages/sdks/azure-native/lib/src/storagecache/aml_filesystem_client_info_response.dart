// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_filesystem_container_storage_interface_response.dart';

/// AML file system client information
class const AmlFilesystemClientInfoResponse({
  /// Container Storage Interface information for the AML file system.
  required final pulumi.Input<AmlFilesystemContainerStorageInterfaceResponse>
  containerStorageInterface,

  /// The version of Lustre running in the AML file system
  required final pulumi.Input<String> lustreVersion,

  /// The IPv4 address used by clients to mount the AML file system's Lustre Management Service (MGS).
  required final pulumi.Input<String> mgsAddress,

  /// Recommended command to mount the AML file system
  required final pulumi.Input<String> mountCommand,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerStorageInterface':
          pulumi.Input.mapInputValue<
            AmlFilesystemContainerStorageInterfaceResponse,
            Map<String, dynamic>
          >(containerStorageInterface, (value) => value.toMap()),
      'lustreVersion': lustreVersion,
      'mgsAddress': mgsAddress,
      'mountCommand': mountCommand,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerStorageInterface: pulumi.decodeObjectInput(
        map['containerStorageInterface'],
        AmlFilesystemContainerStorageInterfaceResponse.fromMap,
      ),
      lustreVersion: pulumi.decodeInput(
        map['lustreVersion'],
        pulumi.decodeString,
      ),
      mgsAddress: pulumi.decodeInput(map['mgsAddress'], pulumi.decodeString),
      mountCommand: pulumi.decodeInput(
        map['mountCommand'],
        pulumi.decodeString,
      ),
    );
  }
}
