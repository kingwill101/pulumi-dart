// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_file_system_configuration_response.dart';
import 'azure_file_share_configuration_response.dart';
import 'cifsmount_configuration_response.dart';
import 'nfsmount_configuration_response.dart';

/// The file system to mount on each node.
class const MountConfigurationResponse({
  /// This property is mutually exclusive with all other properties.
  final pulumi.Input<AzureBlobFileSystemConfigurationResponse?>?
  azureBlobFileSystemConfiguration,

  /// This property is mutually exclusive with all other properties.
  final pulumi.Input<AzureFileShareConfigurationResponse?>?
  azureFileShareConfiguration,

  /// This property is mutually exclusive with all other properties.
  final pulumi.Input<CIFSMountConfigurationResponse?>? cifsMountConfiguration,

  /// This property is mutually exclusive with all other properties.
  final pulumi.Input<NFSMountConfigurationResponse?>? nfsMountConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobFileSystemConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBlobFileSystemConfigurationResponse,
            Map<String, dynamic>
          >(azureBlobFileSystemConfiguration, (value) => value.toMap()),
      'azureFileShareConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileShareConfigurationResponse,
            Map<String, dynamic>
          >(azureFileShareConfiguration, (value) => value.toMap()),
      'cifsMountConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CIFSMountConfigurationResponse,
            Map<String, dynamic>
          >(cifsMountConfiguration, (value) => value.toMap()),
      'nfsMountConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NFSMountConfigurationResponse,
            Map<String, dynamic>
          >(nfsMountConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobFileSystemConfiguration: pulumi.decodeOptionalObjectInput(
        map['azureBlobFileSystemConfiguration'],
        AzureBlobFileSystemConfigurationResponse.fromMap,
      ),
      azureFileShareConfiguration: pulumi.decodeOptionalObjectInput(
        map['azureFileShareConfiguration'],
        AzureFileShareConfigurationResponse.fromMap,
      ),
      cifsMountConfiguration: pulumi.decodeOptionalObjectInput(
        map['cifsMountConfiguration'],
        CIFSMountConfigurationResponse.fromMap,
      ),
      nfsMountConfiguration: pulumi.decodeOptionalObjectInput(
        map['nfsMountConfiguration'],
        NFSMountConfigurationResponse.fromMap,
      ),
    );
  }
}
