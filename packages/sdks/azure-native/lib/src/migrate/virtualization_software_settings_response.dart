// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtualization software settings.
class const VirtualizationSoftwareSettingsResponse({
  /// VMware cloud foundation license cost.
  required final pulumi.Input<double> vMwareCloudFoundationLicenseCost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vMwareCloudFoundationLicenseCost': vMwareCloudFoundationLicenseCost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vMwareCloudFoundationLicenseCost: pulumi.decodeInput(
        map['vMwareCloudFoundationLicenseCost'],
        pulumi.decodeNumber,
      ),
    );
  }
}
