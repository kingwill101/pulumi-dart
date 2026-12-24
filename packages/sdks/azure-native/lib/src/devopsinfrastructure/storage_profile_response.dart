// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_disk_response.dart';

/// The storage profile of the VMSS.
class const StorageProfileResponse({
  /// A list of empty data disks to attach.
  final pulumi.Input<List<DataDiskResponse>?>? dataDisks,

  /// The Azure SKU name of the machines in the pool.
  final pulumi.Input<String?>? osDiskStorageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataDiskResponse>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<DataDiskResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'osDiskStorageAccountType': ?osDiskStorageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, DataDiskResponse.fromMap),
      ),
      osDiskStorageAccountType: pulumi.decodeOptionalInput(
        map['osDiskStorageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
