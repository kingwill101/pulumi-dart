// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyperv_license.dart';

/// HyperV Virtualization Management Settings.
class const HypervVirtualizationManagementSettings({
  /// Licence and support list.
  required final pulumi.Input<List<HypervLicense>> licenseAndSupportList,

  /// Number of physical cores per licence.
  required final pulumi.Input<int> numberOfPhysicalCoresPerLicense,

  /// Software Assurance Cost.
  required final pulumi.Input<double> softwareAssuranceCost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseAndSupportList':
          pulumi.Input.mapInputValue<
            List<HypervLicense>,
            List<Map<String, dynamic>>
          >(
            licenseAndSupportList,
            (value) =>
                pulumi.Input.encodeList<HypervLicense, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'numberOfPhysicalCoresPerLicense': numberOfPhysicalCoresPerLicense,
      'softwareAssuranceCost': softwareAssuranceCost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseAndSupportList: pulumi.decodeInput(
        map['licenseAndSupportList'],
        (value) => pulumi.decodeObjectList(value, HypervLicense.fromMap),
      ),
      numberOfPhysicalCoresPerLicense: pulumi.decodeInput(
        map['numberOfPhysicalCoresPerLicense'],
        pulumi.decodeInt,
      ),
      softwareAssuranceCost: pulumi.decodeInput(
        map['softwareAssuranceCost'],
        pulumi.decodeNumber,
      ),
    );
  }
}
