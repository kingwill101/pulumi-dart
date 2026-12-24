// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInputDriver({
  /// Controls the Address Translation Services (ATS) feature for the input device driver.
  final pulumi.Input<String?>? ats,

  /// Enables or disables the IOMMU feature for the input device driver.
  final pulumi.Input<String?>? iommu,

  /// Configures whether the input device driver uses packed ring.
  final pulumi.Input<String?>? packed,

  /// Sets the page per virtual queue option for the input device driver.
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
