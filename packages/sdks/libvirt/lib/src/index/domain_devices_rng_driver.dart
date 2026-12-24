// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesRngDriver({
  /// Enables or disables Address Translation Services (ATS) for the random number generator driver.
  final pulumi.Input<String?>? ats,

  /// Enables or disables I/O Memory Management Unit (IOMMU) for the random number generator driver.
  final pulumi.Input<String?>? iommu,

  /// Indicates whether packed ring buffers are used for the random number generator driver.
  final pulumi.Input<String?>? packed,

  /// Configures the page per virtual queue setting for the random number generator driver.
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
