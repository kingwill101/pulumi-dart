// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_frontdoor_profile_get_frontdoor_profile_args_doc}
/// Arguments for getFrontdoorProfile.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_frontdoor_profile_get_frontdoor_profile_args_doc}
class const GetFrontdoorProfileArgs({
  /// Specifies the name of the Front Door Profile.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where this Front Door Profile exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
