// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sovereign_get_landing_zone_account_operation_args_doc}
/// Arguments for getLandingZoneAccountOperation.
/// {@endtemplate}
/// {@macro pulumi_sovereign_get_landing_zone_account_operation_args_doc}
class const GetLandingZoneAccountOperationArgs({
  /// The landing zone account.
  required final pulumi.Input<String> landingZoneAccountName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'landingZoneAccountName': landingZoneAccountName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      landingZoneAccountName: pulumi.decodeInput(
        map['landingZoneAccountName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
