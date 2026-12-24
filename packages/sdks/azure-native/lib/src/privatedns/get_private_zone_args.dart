// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_private_zone_args_doc}
/// Arguments for getPrivateZone.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_private_zone_args_doc}
class const GetPrivateZoneArgs({
  /// The name of the Private DNS zone (without a terminating dot).
  required final pulumi.Input<String> privateZoneName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateZoneName': privateZoneName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateZoneName: pulumi.decodeInput(
        map['privateZoneName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
