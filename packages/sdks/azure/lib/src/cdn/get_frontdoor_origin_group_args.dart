// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_frontdoor_origin_group_get_frontdoor_origin_group_args_doc}
/// Arguments for getFrontdoorOriginGroup.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_frontdoor_origin_group_get_frontdoor_origin_group_args_doc}
class const GetFrontdoorOriginGroupArgs({
  /// Specifies the name of the Front Door Origin Group.
  required final pulumi.Input<String> name,

  /// The name of the Front Door Profile within which Front Door Origin Group exists.
  required final pulumi.Input<String> profileName,

  /// The name of the Resource Group where the Front Door Profile exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
