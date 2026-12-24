// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_afdorigin_group_args_doc}
/// Arguments for getAFDOriginGroup.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_afdorigin_group_args_doc}
class const GetAFDOriginGroupArgs({
  /// Name of the origin group which is unique within the endpoint.
  required final pulumi.Input<String> originGroupName,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'originGroupName': originGroupName,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originGroupName: pulumi.decodeInput(
        map['originGroupName'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
