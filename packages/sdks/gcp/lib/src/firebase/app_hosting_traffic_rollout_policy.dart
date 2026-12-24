// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_hosting_traffic_rollout_policy_ignored_path.dart';
import 'app_hosting_traffic_rollout_policy_required_path.dart';

class const AppHostingTrafficRolloutPolicy({
  /// Specifies a branch that triggers a new build to be started with this
  /// policy. If not set, no automatic rollouts will happen.
  final pulumi.Input<String?>? codebaseBranch,

  /// A flag that, if true, prevents rollouts from being created via this RolloutPolicy.
  final pulumi.Input<bool?>? disabled,

  /// (Output)
  /// If disabled is set, the time at which the rollouts were disabled.
  final pulumi.Input<String?>? disabledTime,

  /// A list of file paths patterns to exclude from triggering a rollout.
  /// Patterns in this list take precedence over required_paths.
  /// **Note**: All paths must be in the ignoredPaths in order for the
  /// rollout to be skipped. Limited to 100 paths.
  /// Structure is documented below.
  final pulumi.Input<List<AppHostingTrafficRolloutPolicyIgnoredPath>?>?
  ignoredPaths,

  /// A list of file paths patterns that trigger a build and rollout
  /// if at least one of the changed files in the commit are present in
  /// this list. This field is optional; the rollout policy will default to
  /// triggering on all paths if both ignoredPaths and requiredPaths are
  /// not populated. Limited to 100 paths.
  /// Structure is documented below.
  final pulumi.Input<List<AppHostingTrafficRolloutPolicyRequiredPath>?>?
  requiredPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codebaseBranch': ?codebaseBranch,
      'disabled': ?disabled,
      'disabledTime': ?disabledTime,
      'ignoredPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppHostingTrafficRolloutPolicyIgnoredPath>,
            List<Map<String, dynamic>>
          >(
            ignoredPaths,
            (value) =>
                pulumi.Input.encodeList<
                  AppHostingTrafficRolloutPolicyIgnoredPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requiredPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppHostingTrafficRolloutPolicyRequiredPath>,
            List<Map<String, dynamic>>
          >(
            requiredPaths,
            (value) =>
                pulumi.Input.encodeList<
                  AppHostingTrafficRolloutPolicyRequiredPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codebaseBranch: pulumi.decodeOptionalInput(
        map['codebaseBranch'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      disabledTime: pulumi.decodeOptionalInput(
        map['disabledTime'],
        pulumi.decodeString,
      ),
      ignoredPaths: pulumi.decodeOptionalInput(
        map['ignoredPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          AppHostingTrafficRolloutPolicyIgnoredPath.fromMap,
        ),
      ),
      requiredPaths: pulumi.decodeOptionalInput(
        map['requiredPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          AppHostingTrafficRolloutPolicyRequiredPath.fromMap,
        ),
      ),
    );
  }
}
