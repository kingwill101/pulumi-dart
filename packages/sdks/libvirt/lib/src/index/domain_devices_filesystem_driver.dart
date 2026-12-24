// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemDriver({
  /// Enables or disables Address Translation Services (ATS) for the filesystem driver.
  final pulumi.Input<String?>? ats,

  /// Sets the format type for the filesystem handled by the driver.
  final pulumi.Input<String?>? format,

  /// Indicates whether the I/O Memory Management Unit (IOMMU) is enabled for the filesystem driver.
  final pulumi.Input<String?>? iommu,

  /// Configures the name of the driver for the filesystem.
  final pulumi.Input<String?>? name,

  /// Determines whether the filesystem driver uses packed operations.
  final pulumi.Input<String?>? packed,

  /// Enables page per virtqueue settings for the filesystem driver.
  final pulumi.Input<String?>? pagePerVq,

  /// Configures the queue settings for the filesystem driver.
  final pulumi.Input<double?>? queue,

  /// Specifies the type of the filesystem driver being used.
  final pulumi.Input<String?>? type,

  /// Sets the write policy for the filesystem driver.
  final pulumi.Input<String?>? wrPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ats': ?ats,
      'format': ?format,
      'iommu': ?iommu,
      'name': ?name,
      'packed': ?packed,
      'pagePerVq': ?pagePerVq,
      'queue': ?queue,
      'type': ?type,
      'wrPolicy': ?wrPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ats: pulumi.decodeOptionalInput(map['ats'], pulumi.decodeString),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      iommu: pulumi.decodeOptionalInput(map['iommu'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packed: pulumi.decodeOptionalInput(map['packed'], pulumi.decodeString),
      pagePerVq: pulumi.decodeOptionalInput(
        map['pagePerVq'],
        pulumi.decodeString,
      ),
      queue: pulumi.decodeOptionalInput(map['queue'], pulumi.decodeNumber),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      wrPolicy: pulumi.decodeOptionalInput(
        map['wrPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
