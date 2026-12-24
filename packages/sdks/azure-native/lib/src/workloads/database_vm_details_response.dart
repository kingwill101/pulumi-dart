// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_information_response.dart';

/// Database VM details.
class const DatabaseVmDetailsResponse({
  /// Defines the SAP Instance status.
  required final pulumi.Input<String> status,

  /// Storage details of all the Storage Accounts attached to the Database Virtual Machine. For e.g. NFS on AFS Shared Storage.
  required final pulumi.Input<List<StorageInformationResponse>> storageDetails,

  /// The virtual machine id.
  required final pulumi.Input<String> virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'storageDetails':
          pulumi.Input.mapInputValue<
            List<StorageInformationResponse>,
            List<Map<String, dynamic>>
          >(
            storageDetails,
            (value) =>
                pulumi.Input.encodeList<
                  StorageInformationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualMachineId': virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      storageDetails: pulumi.decodeInput(
        map['storageDetails'],
        (value) =>
            pulumi.decodeObjectList(value, StorageInformationResponse.fromMap),
      ),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
