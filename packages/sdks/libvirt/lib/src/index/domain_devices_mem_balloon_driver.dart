// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesMemBalloonDriver({
  /// Enables the ATS (Address Translation Services) feature for the memory balloon device driver.
  final pulumi.Input<String?>? ats,

  /// Configures the use of IOMMU support by the memory balloon device driver.
  final pulumi.Input<String?>? iommu,

  /// Sets the packed setting for the memory balloon device driver, allowing for optimized memory usage.
  final pulumi.Input<String?>? packed,

  /// Configures the use of per-virtqueue pages for the memory balloon device driver, enhancing performance.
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
