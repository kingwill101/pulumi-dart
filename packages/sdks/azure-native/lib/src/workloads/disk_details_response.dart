// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_sku_response.dart';

/// The supported disk size details for a disk type.
class const DiskDetailsResponse({
  /// The disk tier, e.g. P10, E10.
  final pulumi.Input<String?>? diskTier,

  /// The disk Iops.
  final pulumi.Input<double?>? iopsReadWrite,

  /// The maximum supported disk count.
  final pulumi.Input<double?>? maximumSupportedDiskCount,

  /// The disk provisioned throughput in MBps.
  final pulumi.Input<double?>? mbpsReadWrite,

  /// The minimum supported disk count.
  final pulumi.Input<double?>? minimumSupportedDiskCount,

  /// The disk size in GB.
  final pulumi.Input<double?>? sizeGB,

  /// The type of disk sku. For example, Standard_LRS, Standard_ZRS, Premium_LRS, Premium_ZRS.
  final pulumi.Input<DiskSkuResponse?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskTier': ?diskTier,
      'iopsReadWrite': ?iopsReadWrite,
      'maximumSupportedDiskCount': ?maximumSupportedDiskCount,
      'mbpsReadWrite': ?mbpsReadWrite,
      'minimumSupportedDiskCount': ?minimumSupportedDiskCount,
      'sizeGB': ?sizeGB,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            DiskSkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskTier: pulumi.decodeOptionalInput(
        map['diskTier'],
        pulumi.decodeString,
      ),
      iopsReadWrite: pulumi.decodeOptionalInput(
        map['iopsReadWrite'],
        pulumi.decodeNumber,
      ),
      maximumSupportedDiskCount: pulumi.decodeOptionalInput(
        map['maximumSupportedDiskCount'],
        pulumi.decodeNumber,
      ),
      mbpsReadWrite: pulumi.decodeOptionalInput(
        map['mbpsReadWrite'],
        pulumi.decodeNumber,
      ),
      minimumSupportedDiskCount: pulumi.decodeOptionalInput(
        map['minimumSupportedDiskCount'],
        pulumi.decodeNumber,
      ),
      sizeGB: pulumi.decodeOptionalInput(map['sizeGB'], pulumi.decodeNumber),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        DiskSkuResponse.fromMap,
      ),
    );
  }
}
