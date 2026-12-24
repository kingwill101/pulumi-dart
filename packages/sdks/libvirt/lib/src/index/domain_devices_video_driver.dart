// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesVideoDriver({
  /// Enables or disables Address Translation Services (ATS) for the video device driver.
  final pulumi.Input<String?>? ats,

  /// Controls whether the IOMMU (Input/Output Memory Management Unit) is used by the video device driver.
  final pulumi.Input<String?>? iommu,

  /// Specifies the name of the driver to be used for the video device.
  final pulumi.Input<String?>? name,

  /// Determines if the driver supports packed queues for the video device.
  final pulumi.Input<String?>? packed,

  /// Controls the use of a page per Virtqueue (VQ) for the video device driver.
  final pulumi.Input<String?>? pagePerVq,

  /// Configures the VGA options for the video device driver.
  final pulumi.Input<String?>? vgaConf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ats': ?ats,
      'iommu': ?iommu,
      'name': ?name,
      'packed': ?packed,
      'pagePerVq': ?pagePerVq,
      'vgaConf': ?vgaConf,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ats: pulumi.decodeOptionalInput(map['ats'], pulumi.decodeString),
      iommu: pulumi.decodeOptionalInput(map['iommu'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packed: pulumi.decodeOptionalInput(map['packed'], pulumi.decodeString),
      pagePerVq: pulumi.decodeOptionalInput(
        map['pagePerVq'],
        pulumi.decodeString,
      ),
      vgaConf: pulumi.decodeOptionalInput(map['vgaConf'], pulumi.decodeString),
    );
  }
}
