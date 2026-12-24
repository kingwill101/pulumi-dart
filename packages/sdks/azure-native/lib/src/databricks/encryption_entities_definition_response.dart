// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_v2_response.dart';
import 'managed_disk_encryption_response.dart';

/// Encryption entities for databricks workspace resource.
class const EncryptionEntitiesDefinitionResponse({
  /// Encryption properties for the databricks managed disks. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<ManagedDiskEncryptionResponse?>? managedDisk,

  /// Encryption properties for the databricks managed services. Supported in both Serverless and Hybrid ComputeMode.
  final pulumi.Input<EncryptionV2Response?>? managedServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskEncryptionResponse,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'managedServices':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionV2Response,
            Map<String, dynamic>
          >(managedServices, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDiskEncryptionResponse.fromMap,
      ),
      managedServices: pulumi.decodeOptionalObjectInput(
        map['managedServices'],
        EncryptionV2Response.fromMap,
      ),
    );
  }
}
