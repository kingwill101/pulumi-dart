// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_error_response.dart';

/// DataBox Disk Granular Copy Progress
class const DataBoxDiskGranularCopyProgressResponse({
  /// Id of the account where the data needs to be uploaded.
  required final pulumi.Input<String> accountId,

  /// Available actions on the job.
  required final pulumi.Input<List<String>> actions,

  /// To indicate bytes transferred.
  required final pulumi.Input<double> bytesProcessed,

  /// The Status of the copy
  required final pulumi.Input<String> copyStatus,

  /// Data Account Type.
  required final pulumi.Input<String> dataAccountType,

  /// To indicate directories errored out in the job.
  required final pulumi.Input<double> directoriesErroredOut,

  /// Error, if any, in the stage
  required final pulumi.Input<CloudErrorResponse> error,

  /// Number of files which could not be copied
  required final pulumi.Input<double> filesErroredOut,

  /// Number of files processed
  required final pulumi.Input<double> filesProcessed,

  /// To indicate directories renamed
  required final pulumi.Input<double> invalidDirectoriesProcessed,

  /// Total amount of data not adhering to azure naming conventions which were processed by automatic renaming
  required final pulumi.Input<double> invalidFileBytesUploaded,

  /// Number of files not adhering to azure naming conventions which were processed by automatic renaming
  required final pulumi.Input<double> invalidFilesProcessed,

  /// To indicate if enumeration of data is in progress.
  /// Until this is true, the TotalBytesToProcess may not be valid.
  required final pulumi.Input<bool> isEnumerationInProgress,

  /// Number of folders not adhering to azure naming conventions which were processed by automatic renaming
  required final pulumi.Input<double> renamedContainerCount,

  /// Disk Serial Number.
  required final pulumi.Input<String> serialNumber,

  /// Name of the storage account. This will be empty for data account types other than storage account.
  required final pulumi.Input<String> storageAccountName,

  /// Total amount of data to be processed by the job.
  required final pulumi.Input<double> totalBytesToProcess,

  /// Total files to process
  required final pulumi.Input<double> totalFilesToProcess,

  /// Transfer type of data
  required final pulumi.Input<String> transferType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'actions': actions,
      'bytesProcessed': bytesProcessed,
      'copyStatus': copyStatus,
      'dataAccountType': dataAccountType,
      'directoriesErroredOut': directoriesErroredOut,
      'error':
          pulumi.Input.mapInputValue<CloudErrorResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'filesErroredOut': filesErroredOut,
      'filesProcessed': filesProcessed,
      'invalidDirectoriesProcessed': invalidDirectoriesProcessed,
      'invalidFileBytesUploaded': invalidFileBytesUploaded,
      'invalidFilesProcessed': invalidFilesProcessed,
      'isEnumerationInProgress': isEnumerationInProgress,
      'renamedContainerCount': renamedContainerCount,
      'serialNumber': serialNumber,
      'storageAccountName': storageAccountName,
      'totalBytesToProcess': totalBytesToProcess,
      'totalFilesToProcess': totalFilesToProcess,
      'transferType': transferType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bytesProcessed: pulumi.decodeInput(
        map['bytesProcessed'],
        pulumi.decodeNumber,
      ),
      copyStatus: pulumi.decodeInput(map['copyStatus'], pulumi.decodeString),
      dataAccountType: pulumi.decodeInput(
        map['dataAccountType'],
        pulumi.decodeString,
      ),
      directoriesErroredOut: pulumi.decodeInput(
        map['directoriesErroredOut'],
        pulumi.decodeNumber,
      ),
      error: pulumi.decodeObjectInput(map['error'], CloudErrorResponse.fromMap),
      filesErroredOut: pulumi.decodeInput(
        map['filesErroredOut'],
        pulumi.decodeNumber,
      ),
      filesProcessed: pulumi.decodeInput(
        map['filesProcessed'],
        pulumi.decodeNumber,
      ),
      invalidDirectoriesProcessed: pulumi.decodeInput(
        map['invalidDirectoriesProcessed'],
        pulumi.decodeNumber,
      ),
      invalidFileBytesUploaded: pulumi.decodeInput(
        map['invalidFileBytesUploaded'],
        pulumi.decodeNumber,
      ),
      invalidFilesProcessed: pulumi.decodeInput(
        map['invalidFilesProcessed'],
        pulumi.decodeNumber,
      ),
      isEnumerationInProgress: pulumi.decodeInput(
        map['isEnumerationInProgress'],
        pulumi.decodeBool,
      ),
      renamedContainerCount: pulumi.decodeInput(
        map['renamedContainerCount'],
        pulumi.decodeNumber,
      ),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      totalBytesToProcess: pulumi.decodeInput(
        map['totalBytesToProcess'],
        pulumi.decodeNumber,
      ),
      totalFilesToProcess: pulumi.decodeInput(
        map['totalFilesToProcess'],
        pulumi.decodeNumber,
      ),
      transferType: pulumi.decodeInput(
        map['transferType'],
        pulumi.decodeString,
      ),
    );
  }
}
