// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_auto_upgrade_profile_args_doc}
/// Arguments for getAutoUpgradeProfile.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_auto_upgrade_profile_args_doc}
class const GetAutoUpgradeProfileArgs({
  /// The name of the AutoUpgradeProfile resource.
  required final pulumi.Input<String> autoUpgradeProfileName,

  /// The name of the Fleet resource.
  required final pulumi.Input<String> fleetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeProfileName': autoUpgradeProfileName,
      'fleetName': fleetName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeProfileName: pulumi.decodeInput(
        map['autoUpgradeProfileName'],
        pulumi.decodeString,
      ),
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
