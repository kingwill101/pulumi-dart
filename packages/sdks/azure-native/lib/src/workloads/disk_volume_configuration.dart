// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_sku.dart';

/// The disk configuration required for the selected volume.
class const DiskVolumeConfiguration({
  /// The total number of disks required for the concerned volume.
  final pulumi.Input<double?>? count,

  /// The disk size in GB.
  final pulumi.Input<double?>? sizeGB,

  /// The disk SKU details.
  final pulumi.Input<DiskSku?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'sizeGB': ?sizeGB,
      'sku': ?pulumi.Input.mapOptionalInputValue<DiskSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeNumber),
      sizeGB: pulumi.decodeOptionalInput(map['sizeGB'], pulumi.decodeNumber),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], DiskSku.fromMap),
    );
  }
}
