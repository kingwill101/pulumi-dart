// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'landing_zone_registration_resource_properties.dart';

/// {@template pulumi_sovereign_landing_zone_registration_operation_args_doc}
/// The set of arguments for LandingZoneRegistrationOperation.
/// {@endtemplate}
/// {@macro pulumi_sovereign_landing_zone_registration_operation_args_doc}
class const LandingZoneRegistrationOperationArgs({
  /// The landing zone account.
  required final pulumi.Input<String> landingZoneAccountName,

  /// The name of the landing zone registration resource.
  final pulumi.Input<String?>? landingZoneRegistrationName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<LandingZoneRegistrationResourceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'landingZoneAccountName': landingZoneAccountName,
      'landingZoneRegistrationName': ?landingZoneRegistrationName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            LandingZoneRegistrationResourceProperties,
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
      landingZoneRegistrationName: pulumi.decodeOptionalInput(
        map['landingZoneRegistrationName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        LandingZoneRegistrationResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
