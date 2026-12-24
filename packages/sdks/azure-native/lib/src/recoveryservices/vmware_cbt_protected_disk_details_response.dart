// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_operation_details_response.dart';

/// VMwareCbt protected disk details.
class const VMwareCbtProtectedDiskDetailsResponse({
  /// The disk capacity in bytes.
  required final pulumi.Input<double> capacityInBytes,

  /// The DiskEncryptionSet ARM Id.
  required final pulumi.Input<String> diskEncryptionSetId,

  /// The disk id.
  required final pulumi.Input<String> diskId,

  /// The disk name.
  required final pulumi.Input<String> diskName,

  /// The disk path.
  required final pulumi.Input<String> diskPath,

  /// The disk type.
  final pulumi.Input<String?>? diskType,

  /// A value indicating the gateway operation details.
  required final pulumi.Input<GatewayOperationDetailsResponse>
  gatewayOperationDetails,

  /// A value indicating whether the disk is the OS disk.
  required final pulumi.Input<String> isOSDisk,

  /// The log storage account ARM Id.
  required final pulumi.Input<String> logStorageAccountId,

  /// The key vault secret name of the log storage account.
  required final pulumi.Input<String> logStorageAccountSasSecretName,

  /// The logical sector size (in bytes), 512 by default.
  final pulumi.Input<int?>? sectorSizeInBytes,

  /// The uri of the seed blob.
  required final pulumi.Input<String> seedBlobUri,

  /// The ARM Id of the seed managed disk.
  required final pulumi.Input<String> seedManagedDiskId,

  /// The uri of the target blob.
  required final pulumi.Input<String> targetBlobUri,

  /// The name for the target managed disk.
  final pulumi.Input<String?>? targetDiskName,

  /// The ARM Id of the target managed disk.
  required final pulumi.Input<String> targetManagedDiskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityInBytes': capacityInBytes,
      'diskEncryptionSetId': diskEncryptionSetId,
      'diskId': diskId,
      'diskName': diskName,
      'diskPath': diskPath,
      'diskType': ?diskType,
      'gatewayOperationDetails':
          pulumi.Input.mapInputValue<
            GatewayOperationDetailsResponse,
            Map<String, dynamic>
          >(gatewayOperationDetails, (value) => value.toMap()),
      'isOSDisk': isOSDisk,
      'logStorageAccountId': logStorageAccountId,
      'logStorageAccountSasSecretName': logStorageAccountSasSecretName,
      'sectorSizeInBytes': ?sectorSizeInBytes,
      'seedBlobUri': seedBlobUri,
      'seedManagedDiskId': seedManagedDiskId,
      'targetBlobUri': targetBlobUri,
      'targetDiskName': ?targetDiskName,
      'targetManagedDiskId': targetManagedDiskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityInBytes: pulumi.decodeInput(
        map['capacityInBytes'],
        pulumi.decodeNumber,
      ),
      diskEncryptionSetId: pulumi.decodeInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      diskName: pulumi.decodeInput(map['diskName'], pulumi.decodeString),
      diskPath: pulumi.decodeInput(map['diskPath'], pulumi.decodeString),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      gatewayOperationDetails: pulumi.decodeObjectInput(
        map['gatewayOperationDetails'],
        GatewayOperationDetailsResponse.fromMap,
      ),
      isOSDisk: pulumi.decodeInput(map['isOSDisk'], pulumi.decodeString),
      logStorageAccountId: pulumi.decodeInput(
        map['logStorageAccountId'],
        pulumi.decodeString,
      ),
      logStorageAccountSasSecretName: pulumi.decodeInput(
        map['logStorageAccountSasSecretName'],
        pulumi.decodeString,
      ),
      sectorSizeInBytes: pulumi.decodeOptionalInput(
        map['sectorSizeInBytes'],
        pulumi.decodeInt,
      ),
      seedBlobUri: pulumi.decodeInput(map['seedBlobUri'], pulumi.decodeString),
      seedManagedDiskId: pulumi.decodeInput(
        map['seedManagedDiskId'],
        pulumi.decodeString,
      ),
      targetBlobUri: pulumi.decodeInput(
        map['targetBlobUri'],
        pulumi.decodeString,
      ),
      targetDiskName: pulumi.decodeOptionalInput(
        map['targetDiskName'],
        pulumi.decodeString,
      ),
      targetManagedDiskId: pulumi.decodeInput(
        map['targetManagedDiskId'],
        pulumi.decodeString,
      ),
    );
  }
}
