// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sovereign_get_landing_zone_configuration_operation_args_doc}
/// Arguments for getLandingZoneConfigurationOperation.
/// {@endtemplate}
/// {@macro pulumi_sovereign_get_landing_zone_configuration_operation_args_doc}
class const GetLandingZoneConfigurationOperationArgs({
  /// The landing zone account.
  required final pulumi.Input<String> landingZoneAccountName,

  /// The landing zone configuration name
  required final pulumi.Input<String> landingZoneConfigurationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'landingZoneAccountName': landingZoneAccountName,
      'landingZoneConfigurationName': landingZoneConfigurationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      landingZoneAccountName: pulumi.decodeInput(
        map['landingZoneAccountName'],
        pulumi.decodeString,
      ),
      landingZoneConfigurationName: pulumi.decodeInput(
        map['landingZoneConfigurationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
