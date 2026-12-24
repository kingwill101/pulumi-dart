// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_properties.dart';
import 'nfs_azure_file_properties.dart';

/// Storage properties
class const ManagedEnvironmentStorageProperties({
  /// Azure file properties
  final pulumi.Input<AzureFileProperties?>? azureFile,

  /// NFS Azure file properties
  final pulumi.Input<NfsAzureFileProperties?>? nfsAzureFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileProperties,
            Map<String, dynamic>
          >(azureFile, (value) => value.toMap()),
      'nfsAzureFile':
          ?pulumi.Input.mapOptionalInputValue<
            NfsAzureFileProperties,
            Map<String, dynamic>
          >(nfsAzureFile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFile: pulumi.decodeOptionalObjectInput(
        map['azureFile'],
        AzureFileProperties.fromMap,
      ),
      nfsAzureFile: pulumi.decodeOptionalObjectInput(
        map['nfsAzureFile'],
        NfsAzureFileProperties.fromMap,
      ),
    );
  }
}
