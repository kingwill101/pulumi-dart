// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesVsockDriver({
  /// Enables or disables Address Translation Services (ATS) for the vsock device driver.
  final pulumi.Input<String?>? ats,

  /// Controls whether IOMMU support is enabled for the vsock device driver.
  final pulumi.Input<String?>? iommu,

  /// Determines if the driver supports packed queues for the vsock device.
  final pulumi.Input<String?>? packed,

  /// Configures the use of a page per Virtqueue (VQ) for the vsock device driver.
  final pulumi.Input<String?>? pagePerVq,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ats': ?ats,
      'iommu': ?iommu,
      'packed': ?packed,
      'pagePerVq': ?pagePerVq,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ats: pulumi.decodeOptionalInput(map['ats'], pulumi.decodeString),
      iommu: pulumi.decodeOptionalInput(map['iommu'], pulumi.decodeString),
      packed: pulumi.decodeOptionalInput(map['packed'], pulumi.decodeString),
      pagePerVq: pulumi.decodeOptionalInput(
        map['pagePerVq'],
        pulumi.decodeString,
      ),
    );
  }
}
