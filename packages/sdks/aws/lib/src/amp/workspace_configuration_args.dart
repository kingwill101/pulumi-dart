// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_configuration_limits_per_label_set.dart';
import 'workspace_configuration_timeouts.dart';

/// {@template pulumi_amp_workspace_configuration_workspace_configuration_args_doc}
/// The set of arguments for WorkspaceConfiguration.
/// {@endtemplate}
/// {@macro pulumi_amp_workspace_configuration_workspace_configuration_args_doc}
class const WorkspaceConfigurationArgs({
  /// Configuration block for setting limits on metrics with specific label sets. Detailed below.
  final pulumi.Input<List<WorkspaceConfigurationLimitsPerLabelSet>?>?
  limitsPerLabelSets,

  /// Time window in seconds for accepting out-of-order samples. Must be between 0 and 600 seconds.
  final pulumi.Input<int?>? outOfOrderTimeWindowInSeconds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Number of days to retain metric data in the workspace.
  final pulumi.Input<int?>? retentionPeriodInDays,

  /// Query offset in seconds for rule evaluation. Must be between 0 and 86400 seconds.
  final pulumi.Input<int?>? ruleQueryOffsetInSeconds,
  final pulumi.Input<WorkspaceConfigurationTimeouts?>? timeouts,

  /// ID of the workspace to configure.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limitsPerLabelSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkspaceConfigurationLimitsPerLabelSet>,
            List<Map<String, dynamic>>
          >(
            limitsPerLabelSets,
            (value) =>
                pulumi.Input.encodeList<
                  WorkspaceConfigurationLimitsPerLabelSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outOfOrderTimeWindowInSeconds': ?outOfOrderTimeWindowInSeconds,
      'region': ?region,
      'retentionPeriodInDays': ?retentionPeriodInDays,
      'ruleQueryOffsetInSeconds': ?ruleQueryOffsetInSeconds,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceConfigurationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limitsPerLabelSets: pulumi.decodeOptionalInput(
        map['limitsPerLabelSets'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkspaceConfigurationLimitsPerLabelSet.fromMap,
        ),
      ),
      outOfOrderTimeWindowInSeconds: pulumi.decodeOptionalInput(
        map['outOfOrderTimeWindowInSeconds'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionPeriodInDays: pulumi.decodeOptionalInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      ruleQueryOffsetInSeconds: pulumi.decodeOptionalInput(
        map['ruleQueryOffsetInSeconds'],
        pulumi.decodeInt,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        WorkspaceConfigurationTimeouts.fromMap,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
