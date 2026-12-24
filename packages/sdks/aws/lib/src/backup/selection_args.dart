// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'selection_condition.dart';
import 'selection_selection_tag.dart';

/// {@template pulumi_backup_selection_selection_args_doc}
/// The set of arguments for Selection.
/// {@endtemplate}
/// {@macro pulumi_backup_selection_selection_args_doc}
class const SelectionArgs({
  /// Condition-based filters used to specify sets of resources for a backup plan. See below for details.
  final pulumi.Input<List<SelectionCondition>?>? conditions,

  /// ARN of the IAM role that AWS Backup uses to authenticate when restoring and backing up the target resource. See the [AWS Backup Developer Guide](https://docs.aws.amazon.com/aws-backup/latest/devguide/access-control.html#managed-policies) for additional information about using AWS managed policies or creating custom policies attached to the IAM role.
  required final pulumi.Input<String> iamRoleArn,

  /// Display name of a resource selection document.
  final pulumi.Input<String?>? name,

  /// Array of strings that either contain ARNs or match patterns of resources to exclude from a backup plan.
  final pulumi.Input<List<String>?>? notResources,

  /// Backup plan ID to be associated with the selection of resources.
  required final pulumi.Input<String> planId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Array of strings that either contain ARNs or match patterns of resources to assign to a backup plan.
  final pulumi.Input<List<String>?>? resources,

  /// Tag-based conditions used to specify a set of resources to assign to a backup plan. See below for details.
  final pulumi.Input<List<SelectionSelectionTag>?>? selectionTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SelectionCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  SelectionCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'iamRoleArn': iamRoleArn,
      'name': ?name,
      'notResources': ?notResources,
      'planId': planId,
      'region': ?region,
      'resources': ?resources,
      'selectionTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<SelectionSelectionTag>,
            List<Map<String, dynamic>>
          >(
            selectionTags,
            (value) =>
                pulumi.Input.encodeList<
                  SelectionSelectionTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, SelectionCondition.fromMap),
      ),
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notResources: pulumi.decodeOptionalInput(
        map['notResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selectionTags: pulumi.decodeOptionalInput(
        map['selectionTags'],
        (value) =>
            pulumi.decodeObjectList(value, SelectionSelectionTag.fromMap),
      ),
    );
  }
}
