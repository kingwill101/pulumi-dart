// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_volume.dart';

/// Custom persistent disk resource payload.
class const CustomPersistentDiskResource({
  /// Properties of the custom persistent disk resource payload.
  final pulumi.Input<AzureFileVolume?>? customPersistentDiskProperties,

  /// The resource id of Azure Spring Apps Storage resource.
  required final pulumi.Input<String> storageId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPersistentDiskProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileVolume,
            Map<String, dynamic>
          >(customPersistentDiskProperties, (value) => value.toMap()),
      'storageId': storageId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPersistentDiskProperties: pulumi.decodeOptionalObjectInput(
        map['customPersistentDiskProperties'],
        AzureFileVolume.fromMap,
      ),
      storageId: pulumi.decodeInput(map['storageId'], pulumi.decodeString),
    );
  }
}
