// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'page_rule_actions.dart';

/// Input properties used for looking up and filtering PageRule resources.
class const PageRuleState({
  final pulumi.Input<PageRuleActions?>? actions,

  /// The timestamp of when the Page Rule was created.
  final pulumi.Input<String?>? createdOn,

  /// The timestamp of when the Page Rule was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// The priority of the rule, used to define which Page Rule is processed
  /// over another. A higher number indicates a higher priority. For example,
  /// if you have a catch-all Page Rule (rule A: `/images/*`) but want a more
  /// specific Page Rule to take precedence (rule B: `/images/special/*`),
  /// specify a higher priority for rule B so it overrides rule A.
  final pulumi.Input<int?>? priority,

  /// The status of the Page Rule.
  /// Available values: "active", "disabled".
  final pulumi.Input<String?>? status,
  final pulumi.Input<String?>? target,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            PageRuleActions,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'createdOn': ?createdOn,
      'modifiedOn': ?modifiedOn,
      'priority': ?priority,
      'status': ?status,
      'target': ?target,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalObjectInput(
        map['actions'],
        PageRuleActions.fromMap,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
