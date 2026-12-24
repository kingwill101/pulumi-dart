// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_filter_response.dart';
import 'transformation_rule_action_response.dart';

/// A transformation rule to be applied against Kubernetes resources as they are selected for restoration from a Backup. A rule contains both filtering logic (which resources are subject to transform) and transformation logic.
class const TransformationRuleResponse({
  /// Optional. The description is a user specified string description of the transformation rule.
  required final pulumi.Input<String> description,

  /// A list of transformation rule actions to take against candidate resources. Actions are executed in order defined - this order matters, as they could potentially interfere with each other and the first operation could affect the outcome of the second operation.
  required final pulumi.Input<List<TransformationRuleActionResponse>>
  fieldActions,

  /// Optional. This field is used to specify a set of fields that should be used to determine which resources in backup should be acted upon by the supplied transformation rule actions, and this will ensure that only specific resources are affected by transformation rule actions.
  required final pulumi.Input<ResourceFilterResponse> resourceFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'fieldActions':
          pulumi.Input.mapInputValue<
            List<TransformationRuleActionResponse>,
            List<Map<String, dynamic>>
          >(
            fieldActions,
            (value) =>
                pulumi.Input.encodeList<
                  TransformationRuleActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceFilter':
          pulumi.Input.mapInputValue<
            ResourceFilterResponse,
            Map<String, dynamic>
          >(resourceFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      fieldActions: pulumi.decodeInput(
        map['fieldActions'],
        (value) => pulumi.decodeObjectList(
          value,
          TransformationRuleActionResponse.fromMap,
        ),
      ),
      resourceFilter: pulumi.decodeObjectInput(
        map['resourceFilter'],
        ResourceFilterResponse.fromMap,
      ),
    );
  }
}
