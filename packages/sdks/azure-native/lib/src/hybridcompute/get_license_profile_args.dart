// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridcompute_get_license_profile_args_doc}
/// Arguments for getLicenseProfile.
/// {@endtemplate}
/// {@macro pulumi_hybridcompute_get_license_profile_args_doc}
class const GetLicenseProfileArgs({
  /// The name of the license profile.
  required final pulumi.Input<String> licenseProfileName,

  /// The name of the hybrid machine.
  required final pulumi.Input<String> machineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseProfileName': licenseProfileName,
      'machineName': machineName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseProfileName: pulumi.decodeInput(
        map['licenseProfileName'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
