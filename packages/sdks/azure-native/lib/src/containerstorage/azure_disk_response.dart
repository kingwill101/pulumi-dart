// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_response.dart';
import 'encryption_response.dart';

/// Azure Disk Pool Properties
class const AzureDiskResponse({
  /// Only required if individual disk selection is desired. Path to disk, e.g. &lt;nodename&gt;:/dev/sda or WWN. Supports specifying multiple disks (same syntax as tags).
  final pulumi.Input<List<DiskResponse>?>? disks,

  /// Encryption specifies the encryption configuration for the Azure Disk pool
  final pulumi.Input<EncryptionResponse?>? encryption,

  /// Managed resource group for the pool.
  required final pulumi.Input<String> resourceGroup,

  /// Sku name
  final pulumi.Input<String?>? skuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiskResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<DiskResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionResponse,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'resourceGroup': resourceGroup,
      'skuName': ?skuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, DiskResponse.fromMap),
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
    );
  }
}
