// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_iommu_driver_granule.dart';

class const DomainDevicesIommuDriver({
  /// Configures the address width bits for the IOMMU driver.
  final pulumi.Input<double?>? awBits,

  /// Sets the caching mode for the IOMMU device.
  final pulumi.Input<String?>? cachingMode,

  /// Indicates if DMA address translation is enabled for the IOMMU driver.
  final pulumi.Input<String?>? dmaTranslation,

  /// Configures the EIM (External Interrupt Management) setting for the IOMMU driver.
  final pulumi.Input<String?>? eim,
  final pulumi.Input<DomainDevicesIommuDriverGranule?>? granule,

  /// Sets the interrupt remapping feature for the IOMMU driver, allowing for improved handling of interrupts.
  final pulumi.Input<String?>? intRemap,

  /// Enables the IOTLB (Input/Output Translation Lookaside Buffer) feature for the IOMMU driver, optimizing memory translation for I/O devices.
  final pulumi.Input<String?>? iotlb,

  /// Controls the passthrough capability of the IOMMU driver, allowing direct device assignments.
  final pulumi.Input<String?>? passthrough,
  final pulumi.Input<double?>? pciBus,

  /// Configures the XT (Extended Translation) support for the IOMMU driver, enabling advanced memory translation features.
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
            DomainDevicesIommuDriverGranule,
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
        DomainDevicesIommuDriverGranule.fromMap,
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
