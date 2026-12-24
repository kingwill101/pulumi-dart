// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_plan_restore_config_transformation_rule_field_action.dart';
import 'restore_plan_restore_config_transformation_rule_resource_filter.dart';

class const RestorePlanRestoreConfigTransformationRule({
  /// The description is a user specified string description
  /// of the transformation rule.
  final pulumi.Input<String?>? description,

  /// A list of transformation rule actions to take against candidate
  /// resources. Actions are executed in order defined - this order
  /// matters, as they could potentially interfere with each other and
  /// the first operation could affect the outcome of the second operation.
  /// Structure is documented below.
  required final pulumi.Input<
    List<RestorePlanRestoreConfigTransformationRuleFieldAction>
  >
  fieldActions,

  /// This field is used to specify a set of fields that should be used to
  /// determine which resources in backup should be acted upon by the
  /// supplied transformation rule actions, and this will ensure that only
  /// specific resources are affected by transformation rule actions.
  /// Structure is documented below.
  final pulumi.Input<RestorePlanRestoreConfigTransformationRuleResourceFilter?>?
  resourceFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'fieldActions':
          pulumi.Input.mapInputValue<
            List<RestorePlanRestoreConfigTransformationRuleFieldAction>,
            List<Map<String, dynamic>>
          >(
            fieldActions,
            (value) =>
                pulumi.Input.encodeList<
                  RestorePlanRestoreConfigTransformationRuleFieldAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceFilter':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePlanRestoreConfigTransformationRuleResourceFilter,
            Map<String, dynamic>
          >(resourceFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fieldActions: pulumi.decodeInput(
        map['fieldActions'],
        (value) => pulumi.decodeObjectList(
          value,
          RestorePlanRestoreConfigTransformationRuleFieldAction.fromMap,
        ),
      ),
      resourceFilter: pulumi.decodeOptionalObjectInput(
        map['resourceFilter'],
        RestorePlanRestoreConfigTransformationRuleResourceFilter.fromMap,
      ),
    );
  }
}
