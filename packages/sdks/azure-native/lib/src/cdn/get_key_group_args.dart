// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_key_group_args_doc}
/// Arguments for getKeyGroup.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_key_group_args_doc}
class const GetKeyGroupArgs({
  /// Name of the KeyGroup under the profile.
  required final pulumi.Input<String> keyGroupName,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyGroupName': keyGroupName,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyGroupName: pulumi.decodeInput(
        map['keyGroupName'],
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
