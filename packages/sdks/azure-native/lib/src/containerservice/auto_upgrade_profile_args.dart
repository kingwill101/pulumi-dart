// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_upgrade_node_image_selection.dart';

/// {@template pulumi_containerservice_auto_upgrade_profile_args_doc}
/// The set of arguments for AutoUpgradeProfile.
/// {@endtemplate}
/// {@macro pulumi_containerservice_auto_upgrade_profile_args_doc}
class const AutoUpgradeProfileArgs({
  /// The name of the AutoUpgradeProfile resource.
  final pulumi.Input<String?>? autoUpgradeProfileName,

  /// Configures how auto-upgrade will be run.
  required final pulumi.Input<dynamic> channel,

  /// If set to False: the auto upgrade has effect - target managed clusters will be upgraded on schedule.
  /// If set to True: the auto upgrade has no effect - no upgrade will be run on the target managed clusters.
  /// This is a boolean and not an enum because enabled/disabled are all available states of the auto upgrade profile.
  /// By default, this is set to False.
  final pulumi.Input<bool?>? disabled,

  /// The name of the Fleet resource.
  required final pulumi.Input<String> fleetName,

  /// The node image upgrade to be applied to the target clusters in auto upgrade.
  final pulumi.Input<AutoUpgradeNodeImageSelection?>? nodeImageSelection,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource id of the UpdateStrategy resource to reference. If not specified, the auto upgrade will run on all clusters which are members of the fleet.
  final pulumi.Input<String?>? updateStrategyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeProfileName': ?autoUpgradeProfileName,
      'channel': channel,
      'disabled': ?disabled,
      'fleetName': fleetName,
      'nodeImageSelection':
          ?pulumi.Input.mapOptionalInputValue<
            AutoUpgradeNodeImageSelection,
            Map<String, dynamic>
          >(nodeImageSelection, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'updateStrategyId': ?updateStrategyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeProfileName: pulumi.decodeOptionalInput(
        map['autoUpgradeProfileName'],
        pulumi.decodeString,
      ),
      channel: pulumi.decodeInput(map['channel'], (value) => value),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      nodeImageSelection: pulumi.decodeOptionalObjectInput(
        map['nodeImageSelection'],
        AutoUpgradeNodeImageSelection.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      updateStrategyId: pulumi.decodeOptionalInput(
        map['updateStrategyId'],
        pulumi.decodeString,
      ),
    );
  }
}
