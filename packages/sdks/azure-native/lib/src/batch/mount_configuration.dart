// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_file_system_configuration.dart';
import 'azure_file_share_configuration.dart';
import 'cifsmount_configuration.dart';
import 'nfsmount_configuration.dart';

/// The file system to mount on each node.
class const MountConfiguration({
  /// This property is mutually exclusive with all other properties.
  final pulumi.Input<AzureBlobFileSystemConfiguration?>?
  azureBlobFileSystemConfiguration,

  /// This property is mutually exclusive with all other properties.
  final pulumi.Input<AzureFileShareConfiguration?>? azureFileShareConfiguration,

  /// This property is mutually exclusive with all other properties.
  final pulumi.Input<CIFSMountConfiguration?>? cifsMountConfiguration,

  /// This property is mutually exclusive with all other properties.
  final pulumi.Input<NFSMountConfiguration?>? nfsMountConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobFileSystemConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBlobFileSystemConfiguration,
            Map<String, dynamic>
          >(azureBlobFileSystemConfiguration, (value) => value.toMap()),
      'azureFileShareConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileShareConfiguration,
            Map<String, dynamic>
          >(azureFileShareConfiguration, (value) => value.toMap()),
      'cifsMountConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CIFSMountConfiguration,
            Map<String, dynamic>
          >(cifsMountConfiguration, (value) => value.toMap()),
      'nfsMountConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NFSMountConfiguration,
            Map<String, dynamic>
          >(nfsMountConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobFileSystemConfiguration: pulumi.decodeOptionalObjectInput(
        map['azureBlobFileSystemConfiguration'],
        AzureBlobFileSystemConfiguration.fromMap,
      ),
      azureFileShareConfiguration: pulumi.decodeOptionalObjectInput(
        map['azureFileShareConfiguration'],
        AzureFileShareConfiguration.fromMap,
      ),
      cifsMountConfiguration: pulumi.decodeOptionalObjectInput(
        map['cifsMountConfiguration'],
        CIFSMountConfiguration.fromMap,
      ),
      nfsMountConfiguration: pulumi.decodeOptionalObjectInput(
        map['nfsMountConfiguration'],
        NFSMountConfiguration.fromMap,
      ),
    );
  }
}
