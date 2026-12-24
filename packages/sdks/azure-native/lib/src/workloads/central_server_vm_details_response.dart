// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_information_response.dart';

/// The SAP Central Services Instance VM details.
class const CentralServerVmDetailsResponse({
  /// Storage details of all the Storage Accounts attached to the ASCS Virtual Machine. For e.g. NFS on AFS Shared Storage.
  required final pulumi.Input<List<StorageInformationResponse>> storageDetails,

  /// Defines the type of central server VM.
  required final pulumi.Input<String> type,

  /// The virtual machine id.
  required final pulumi.Input<String> virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'type': type,
      'virtualMachineId': virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageDetails: pulumi.decodeInput(
        map['storageDetails'],
        (value) =>
            pulumi.decodeObjectList(value, StorageInformationResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
