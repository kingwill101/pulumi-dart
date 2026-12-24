// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_powerbidedicated_get_auto_scale_vcore_args_doc}
/// Arguments for getAutoScaleVCore.
/// {@endtemplate}
/// {@macro pulumi_powerbidedicated_get_auto_scale_vcore_args_doc}
class const GetAutoScaleVCoreArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the auto scale v-core. It must be a minimum of 3 characters, and a maximum of 63.
  required final pulumi.Input<String> vcoreName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'vcoreName': vcoreName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vcoreName: pulumi.decodeInput(map['vcoreName'], pulumi.decodeString),
    );
  }
}
