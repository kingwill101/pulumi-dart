// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskBlockIo({
  /// Sets the granularity for discard operations performed by the disk.
  final pulumi.Input<double?>? discardGranularity,

  /// Specifies the logical block size of the disk, affecting read/write operations.
  final pulumi.Input<double?>? logicalBlockSize,

  /// Configures the physical block size of the disk.
  final pulumi.Input<double?>? physicalBlockSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discardGranularity': ?discardGranularity,
      'logicalBlockSize': ?logicalBlockSize,
      'physicalBlockSize': ?physicalBlockSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discardGranularity: pulumi.decodeOptionalInput(
        map['discardGranularity'],
        pulumi.decodeNumber,
      ),
      logicalBlockSize: pulumi.decodeOptionalInput(
        map['logicalBlockSize'],
        pulumi.decodeNumber,
      ),
      physicalBlockSize: pulumi.decodeOptionalInput(
        map['physicalBlockSize'],
        pulumi.decodeNumber,
      ),
    );
  }
}
