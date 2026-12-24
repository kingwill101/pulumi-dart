// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk.dart';
import 'encryption.dart';

/// Azure Disk Pool Properties
class const AzureDisk({
  /// Only required if individual disk selection is desired. Path to disk, e.g. &lt;nodename&gt;:/dev/sda or WWN. Supports specifying multiple disks (same syntax as tags).
  final pulumi.Input<List<Disk>?>? disks,

  /// Encryption specifies the encryption configuration for the Azure Disk pool
  final pulumi.Input<Encryption?>? encryption,

  /// Sku name
  final pulumi.Input<dynamic>? skuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<Disk>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) => pulumi.Input.encodeList<Disk, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'skuName': ?skuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, Disk.fromMap),
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], (value) => value),
    );
  }
}
