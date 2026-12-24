// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesSoundDriver({
  /// This field determines whether the ATS feature is enabled for the sound device driver in the domain.
  final pulumi.Input<String?>? ats,

  /// This field configures the IOMMU settings for the sound device driver in the guest domain.
  final pulumi.Input<String?>? iommu,

  /// This field enables or disables packed mode for the sound device driver configuration in the domain.
  final pulumi.Input<String?>? packed,

  /// This field sets the page per virtual queue attribute for the sound device driver in the domain.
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
