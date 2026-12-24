// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sovereign_get_landing_zone_registration_operation_args_doc}
/// Arguments for getLandingZoneRegistrationOperation.
/// {@endtemplate}
/// {@macro pulumi_sovereign_get_landing_zone_registration_operation_args_doc}
class const GetLandingZoneRegistrationOperationArgs({
  /// The landing zone account.
  required final pulumi.Input<String> landingZoneAccountName,

  /// The name of the landing zone registration resource.
  required final pulumi.Input<String> landingZoneRegistrationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'landingZoneAccountName': landingZoneAccountName,
      'landingZoneRegistrationName': landingZoneRegistrationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      landingZoneAccountName: pulumi.decodeInput(
        map['landingZoneAccountName'],
        pulumi.decodeString,
      ),
      landingZoneRegistrationName: pulumi.decodeInput(
        map['landingZoneRegistrationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
