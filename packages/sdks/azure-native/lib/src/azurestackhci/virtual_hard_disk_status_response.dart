// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_hard_disk_download_status_response.dart';
import 'virtual_hard_disk_status_provisioning_status_response.dart';
import 'virtual_hard_disk_upload_status_response.dart';

/// The observed state of virtual hard disks
class const VirtualHardDiskStatusResponse({
  /// The download status of the virtual hard disk
  final pulumi.Input<VirtualHardDiskDownloadStatusResponse?>? downloadStatus,

  /// VirtualHardDisk provisioning error code
  final pulumi.Input<String?>? errorCode,

  /// Descriptive error message
  final pulumi.Input<String?>? errorMessage,

  /// Provisioning status of the vhd
  final pulumi.Input<VirtualHardDiskStatusProvisioningStatusResponse?>?
  provisioningStatus,

  /// The upload status of the virtual hard disk
  final pulumi.Input<VirtualHardDiskUploadStatusResponse?>? uploadStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'downloadStatus':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHardDiskDownloadStatusResponse,
            Map<String, dynamic>
          >(downloadStatus, (value) => value.toMap()),
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'provisioningStatus':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHardDiskStatusProvisioningStatusResponse,
            Map<String, dynamic>
          >(provisioningStatus, (value) => value.toMap()),
      'uploadStatus':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHardDiskUploadStatusResponse,
            Map<String, dynamic>
          >(uploadStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      downloadStatus: pulumi.decodeOptionalObjectInput(
        map['downloadStatus'],
        VirtualHardDiskDownloadStatusResponse.fromMap,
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
        VirtualHardDiskStatusProvisioningStatusResponse.fromMap,
      ),
      uploadStatus: pulumi.decodeOptionalObjectInput(
        map['uploadStatus'],
        VirtualHardDiskUploadStatusResponse.fromMap,
      ),
    );
  }
}
