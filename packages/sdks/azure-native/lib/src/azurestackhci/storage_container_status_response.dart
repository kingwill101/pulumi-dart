// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_container_status_provisioning_status_response.dart';

/// The observed state of storage containers
class const StorageContainerStatusResponse({
  /// Amount of space available on the disk in MB
  final pulumi.Input<double?>? availableSizeMB,

  /// Total size of the disk in MB
  final pulumi.Input<double?>? containerSizeMB,

  /// StorageContainer provisioning error code
  final pulumi.Input<String?>? errorCode,

  /// Descriptive error message
  final pulumi.Input<String?>? errorMessage,

  /// Storage container's provisioning status
  final pulumi.Input<StorageContainerStatusProvisioningStatusResponse?>?
  provisioningStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableSizeMB': ?availableSizeMB,
      'containerSizeMB': ?containerSizeMB,
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'provisioningStatus':
          ?pulumi.Input.mapOptionalInputValue<
            StorageContainerStatusProvisioningStatusResponse,
            Map<String, dynamic>
          >(provisioningStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableSizeMB: pulumi.decodeOptionalInput(
        map['availableSizeMB'],
        pulumi.decodeNumber,
      ),
      containerSizeMB: pulumi.decodeOptionalInput(
        map['containerSizeMB'],
        pulumi.decodeNumber,
      ),
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      provisioningStatus: pulumi.decodeOptionalObjectInput(
        map['provisioningStatus'],
        StorageContainerStatusProvisioningStatusResponse.fromMap,
      ),
    );
  }
}
