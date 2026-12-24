// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_iomm_use_driver_granule.dart';

class const DomainDevicesIommUseDriver({
  /// Sets the IOMMU address width in bits (aw_bits) used for DMA mappings; value is a positive integer appropriate to the chosen IOMMU model (for example, 39 or 48).
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#iommu-devices&gt;
  final pulumi.Input<double?>? awBits,

  /// Enables or disables IOMMU page table caching mode, with valid values "on" or "off" (presence controls whether the device advertises caching to the guest).
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#iommu-devices&gt;
  final pulumi.Input<String?>? cachingMode,

  /// Controls whether DMA translation is performed by the IOMMU, with valid values "on" or "off" (for example, "off" can approximate passthrough behavior).
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#iommu-devices&gt;
  final pulumi.Input<String?>? dmaTranslation,

  /// Toggles extended interrupt mode (EIM) support for the IOMMU, with valid values "on" or "off".
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#iommu-devices&gt;
  final pulumi.Input<String?>? eim,
  final pulumi.Input<DomainDevicesIommUseDriverGranule?>? granule,

  /// Enables or disables interrupt remapping for the IOMMU, with valid values "on" or "off".
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#iommu-devices&gt;
  final pulumi.Input<String?>? intRemap,

  /// Controls whether the IOMMU exposes an IOTLB (I/O TLB) interface to the guest, with valid values "on" or "off".
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#iommu-devices&gt;
  final pulumi.Input<String?>? iotlb,

  /// Selects passthrough mode for the IOMMU so that guest devices can bypass translation, with valid values "on" or "off".
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#iommu-devices&gt;
  final pulumi.Input<String?>? passthrough,
  final pulumi.Input<double?>? pciBus,

  /// Toggles support for extended translation (xtsup) features of the IOMMU, with valid values "on" or "off".
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#iommu-devices&gt;
  final pulumi.Input<String?>? xtSup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awBits': ?awBits,
      'cachingMode': ?cachingMode,
      'dmaTranslation': ?dmaTranslation,
      'eim': ?eim,
      'granule':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesIommUseDriverGranule,
            Map<String, dynamic>
          >(granule, (value) => value.toMap()),
      'intRemap': ?intRemap,
      'iotlb': ?iotlb,
      'passthrough': ?passthrough,
      'pciBus': ?pciBus,
      'xtSup': ?xtSup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awBits: pulumi.decodeOptionalInput(map['awBits'], pulumi.decodeNumber),
      cachingMode: pulumi.decodeOptionalInput(
        map['cachingMode'],
        pulumi.decodeString,
      ),
      dmaTranslation: pulumi.decodeOptionalInput(
        map['dmaTranslation'],
        pulumi.decodeString,
      ),
      eim: pulumi.decodeOptionalInput(map['eim'], pulumi.decodeString),
      granule: pulumi.decodeOptionalObjectInput(
        map['granule'],
        DomainDevicesIommUseDriverGranule.fromMap,
      ),
      intRemap: pulumi.decodeOptionalInput(
        map['intRemap'],
        pulumi.decodeString,
      ),
      iotlb: pulumi.decodeOptionalInput(map['iotlb'], pulumi.decodeString),
      passthrough: pulumi.decodeOptionalInput(
        map['passthrough'],
        pulumi.decodeString,
      ),
      pciBus: pulumi.decodeOptionalInput(map['pciBus'], pulumi.decodeNumber),
      xtSup: pulumi.decodeOptionalInput(map['xtSup'], pulumi.decodeString),
    );
  }
}
