// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyperv_license_response.dart';

/// HyperV Virtualization Management Settings.
class const HypervVirtualizationManagementSettingsResponse({
  /// Licence and support list.
  required final pulumi.Input<List<HypervLicenseResponse>>
  licenseAndSupportList,

  /// Number of physical cores per licence.
  required final pulumi.Input<int> numberOfPhysicalCoresPerLicense,

  /// Software Assurance Cost.
  required final pulumi.Input<double> softwareAssuranceCost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseAndSupportList':
          pulumi.Input.mapInputValue<
            List<HypervLicenseResponse>,
            List<Map<String, dynamic>>
          >(
            licenseAndSupportList,
            (value) =>
                pulumi.Input.encodeList<
                  HypervLicenseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberOfPhysicalCoresPerLicense': numberOfPhysicalCoresPerLicense,
      'softwareAssuranceCost': softwareAssuranceCost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseAndSupportList: pulumi.decodeInput(
        map['licenseAndSupportList'],
        (value) =>
            pulumi.decodeObjectList(value, HypervLicenseResponse.fromMap),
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
