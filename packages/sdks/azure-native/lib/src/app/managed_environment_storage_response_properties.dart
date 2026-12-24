// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_properties_response.dart';
import 'nfs_azure_file_properties_response.dart';

/// Storage properties
class const ManagedEnvironmentStorageResponseProperties({
  /// Azure file properties
  final pulumi.Input<AzureFilePropertiesResponse?>? azureFile,

  /// NFS Azure file properties
  final pulumi.Input<NfsAzureFilePropertiesResponse?>? nfsAzureFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFilePropertiesResponse,
            Map<String, dynamic>
          >(azureFile, (value) => value.toMap()),
      'nfsAzureFile':
          ?pulumi.Input.mapOptionalInputValue<
            NfsAzureFilePropertiesResponse,
            Map<String, dynamic>
          >(nfsAzureFile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFile: pulumi.decodeOptionalObjectInput(
        map['azureFile'],
        AzureFilePropertiesResponse.fromMap,
      ),
      nfsAzureFile: pulumi.decodeOptionalObjectInput(
        map['nfsAzureFile'],
        NfsAzureFilePropertiesResponse.fromMap,
      ),
    );
  }
}
