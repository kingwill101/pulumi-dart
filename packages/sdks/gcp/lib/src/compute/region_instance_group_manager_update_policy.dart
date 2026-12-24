// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionInstanceGroupManagerUpdatePolicy({
  /// ) - Specifies the allowed actions list for this update. Valid values are: `"NONE"`, `"REFRESH"`, `"RESTART_IN_PLACE"`, `"RESTART"`, `"REPLACE"`. `allowedActions` is the only way to request `RESTART_IN_PLACE`. Conflicts with `minimalAction` and `mostDisruptiveAllowedAction`.
  final pulumi.Input<List<String>?>? allowedActions,

  /// The instance redistribution policy for regional managed instance groups. Valid values are: `"PROACTIVE"`, `"NONE"`. If `PROACTIVE` (default), the group attempts to maintain an even distribution of VM instances across zones in the region. If `NONE`, proactive redistribution is disabled.
  final pulumi.Input<String?>? instanceRedistributionType,

  /// , Specifies a fixed number of VM instances. This must be a positive integer. Conflicts with `maxSurgePercent`. Both cannot be 0.
  final pulumi.Input<int?>? maxSurgeFixed,

  /// , Specifies a percentage of instances between 0 to 100%, inclusive. For example, specify 80 for 80%. Conflicts with `maxSurgeFixed`.
  final pulumi.Input<int?>? maxSurgePercent,

  /// , Specifies a fixed number of VM instances. This must be a positive integer.
  final pulumi.Input<int?>? maxUnavailableFixed,

  /// , Specifies a percentage of instances between 0 to 100%, inclusive. For example, specify 80 for 80%..
  final pulumi.Input<int?>? maxUnavailablePercent,

  /// ), Minimum number of seconds to wait for after a newly created instance becomes available. This value must be from range [0, 3600]
  final pulumi.Input<int?>? minReadySec,

  /// Minimal action to be taken on an instance. You can specify either `NONE` to forbid any actions, `REFRESH` to update without stopping instances, `RESTART` to restart existing instances or `REPLACE` to delete and create new instances from the target template. If you specify a `REFRESH`, the Updater will attempt to perform that action only. However, if the Updater determines that the minimal action you specify is not enough to perform the update, it might perform a more disruptive action. Required in the `google` provider; optional in `google-beta` when `allowedActions` is set (conflicts with `allowedActions`).
  final pulumi.Input<String?>? minimalAction,

  /// Most disruptive action that is allowed to be taken on an instance. You can specify either NONE to forbid any actions, REFRESH to allow actions that do not need instance restart, RESTART to allow actions that can be applied without instance replacing or REPLACE to allow all possible actions. If the Updater determines that the minimal update action needed is more disruptive than most disruptive allowed action you specify it will not perform the update at all. Conflicts with `allowedActions`.
  final pulumi.Input<String?>? mostDisruptiveAllowedAction,

  /// , The instance replacement method for managed instance groups. Valid values are: "RECREATE", "SUBSTITUTE". If SUBSTITUTE (default), the group replaces VM instances with new instances that have randomly generated names. If RECREATE, instance names are preserved.  You must also set maxUnavailableFixed or maxUnavailablePercent to be greater than 0.
  /// - - -
  final pulumi.Input<String?>? replacementMethod,

  /// The type of update process. You can specify either `PROACTIVE` so that the instance group manager proactively executes actions in order to bring instances to their target versions or `OPPORTUNISTIC` so that no action is proactively executed but the update will be performed as part of other actions (for example, resizes or recreateInstances calls).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedActions': ?allowedActions,
      'instanceRedistributionType': ?instanceRedistributionType,
      'maxSurgeFixed': ?maxSurgeFixed,
      'maxSurgePercent': ?maxSurgePercent,
      'maxUnavailableFixed': ?maxUnavailableFixed,
      'maxUnavailablePercent': ?maxUnavailablePercent,
      'minReadySec': ?minReadySec,
      'minimalAction': ?minimalAction,
      'mostDisruptiveAllowedAction': ?mostDisruptiveAllowedAction,
      'replacementMethod': ?replacementMethod,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedActions: pulumi.decodeOptionalInput(
        map['allowedActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceRedistributionType: pulumi.decodeOptionalInput(
        map['instanceRedistributionType'],
        pulumi.decodeString,
      ),
      maxSurgeFixed: pulumi.decodeOptionalInput(
        map['maxSurgeFixed'],
        pulumi.decodeInt,
      ),
      maxSurgePercent: pulumi.decodeOptionalInput(
        map['maxSurgePercent'],
        pulumi.decodeInt,
      ),
      maxUnavailableFixed: pulumi.decodeOptionalInput(
        map['maxUnavailableFixed'],
        pulumi.decodeInt,
      ),
      maxUnavailablePercent: pulumi.decodeOptionalInput(
        map['maxUnavailablePercent'],
        pulumi.decodeInt,
      ),
      minReadySec: pulumi.decodeOptionalInput(
        map['minReadySec'],
        pulumi.decodeInt,
      ),
      minimalAction: pulumi.decodeOptionalInput(
        map['minimalAction'],
        pulumi.decodeString,
      ),
      mostDisruptiveAllowedAction: pulumi.decodeOptionalInput(
        map['mostDisruptiveAllowedAction'],
        pulumi.decodeString,
      ),
      replacementMethod: pulumi.decodeOptionalInput(
        map['replacementMethod'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
