// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'landing_zone_configuration_resource_properties.dart';

/// {@template pulumi_sovereign_landing_zone_configuration_operation_args_doc}
/// The set of arguments for LandingZoneConfigurationOperation.
/// {@endtemplate}
/// {@macro pulumi_sovereign_landing_zone_configuration_operation_args_doc}
class const LandingZoneConfigurationOperationArgs({
  /// The landing zone account.
  required final pulumi.Input<String> landingZoneAccountName,

  /// The landing zone configuration name
  final pulumi.Input<String?>? landingZoneConfigurationName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<LandingZoneConfigurationResourceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'landingZoneAccountName': landingZoneAccountName,
      'landingZoneConfigurationName': ?landingZoneConfigurationName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            LandingZoneConfigurationResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      landingZoneAccountName: pulumi.decodeInput(
        map['landingZoneAccountName'],
        pulumi.decodeString,
      ),
      landingZoneConfigurationName: pulumi.decodeOptionalInput(
        map['landingZoneConfigurationName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        LandingZoneConfigurationResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
