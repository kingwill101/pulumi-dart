// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_v2.dart';
import 'managed_disk_encryption.dart';

/// Encryption entities for databricks workspace resource.
class const EncryptionEntitiesDefinition({
  /// Encryption properties for the databricks managed disks. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<ManagedDiskEncryption?>? managedDisk,

  /// Encryption properties for the databricks managed services. Supported in both Serverless and Hybrid ComputeMode.
  final pulumi.Input<EncryptionV2?>? managedServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDiskEncryption,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'managedServices':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionV2,
            Map<String, dynamic>
          >(managedServices, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        ManagedDiskEncryption.fromMap,
      ),
      managedServices: pulumi.decodeOptionalObjectInput(
        map['managedServices'],
        EncryptionV2.fromMap,
      ),
    );
  }
}
