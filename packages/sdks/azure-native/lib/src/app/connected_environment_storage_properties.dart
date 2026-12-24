// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_properties.dart';
import 'smb_storage.dart';

/// Storage properties
class const ConnectedEnvironmentStorageProperties({
  /// Azure file properties
  final pulumi.Input<AzureFileProperties?>? azureFile,

  /// SMB storage properties
  final pulumi.Input<SmbStorage?>? smb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileProperties,
            Map<String, dynamic>
          >(azureFile, (value) => value.toMap()),
      'smb':
          ?pulumi.Input.mapOptionalInputValue<SmbStorage, Map<String, dynamic>>(
            smb,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFile: pulumi.decodeOptionalObjectInput(
        map['azureFile'],
        AzureFileProperties.fromMap,
      ),
      smb: pulumi.decodeOptionalObjectInput(map['smb'], SmbStorage.fromMap),
    );
  }
}
