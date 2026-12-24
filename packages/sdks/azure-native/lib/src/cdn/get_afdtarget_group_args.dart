// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_afdtarget_group_args_doc}
/// Arguments for getAFDTargetGroup.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_afdtarget_group_args_doc}
class const GetAFDTargetGroupArgs({
  /// Name of the Azure Front Door Standard or Azure Front Door Premium which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// Name of the Resource group within the Azure subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Target Group under the profile.
  required final pulumi.Input<String> targetGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'targetGroupName': targetGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetGroupName: pulumi.decodeInput(
        map['targetGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
