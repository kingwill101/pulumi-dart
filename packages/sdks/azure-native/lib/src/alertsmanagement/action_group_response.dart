// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditions_response.dart';
import 'scope_response.dart';

/// Action rule with action group configuration
class const ActionGroupResponse({
  /// Action group to trigger if action rule matches
  required final pulumi.Input<String> actionGroupId,

  /// conditions on which alerts will be filtered
  final pulumi.Input<ConditionsResponse?>? conditions,

  /// Creation time of action rule. Date-Time in ISO-8601 format.
  required final pulumi.Input<String> createdAt,

  /// Created by user name.
  required final pulumi.Input<String> createdBy,

  /// Description of action rule
  final pulumi.Input<String?>? description,

  /// Last updated time of action rule. Date-Time in ISO-8601 format.
  required final pulumi.Input<String> lastModifiedAt,

  /// Last modified by user name.
  required final pulumi.Input<String> lastModifiedBy,

  /// scope on which action rule will apply
  final pulumi.Input<ScopeResponse?>? scope,

  /// Indicates if the given action rule is enabled or disabled
  final pulumi.Input<String?>? status,

  /// Indicates type of action rule
  /// Expected value is 'ActionGroup'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupId': actionGroupId,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionsResponse,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'createdAt': createdAt,
      'createdBy': createdBy,
      'description': ?description,
      'lastModifiedAt': lastModifiedAt,
      'lastModifiedBy': lastModifiedBy,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeResponse,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'status': ?status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupId: pulumi.decodeInput(
        map['actionGroupId'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalObjectInput(
        map['conditions'],
        ConditionsResponse.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      lastModifiedBy: pulumi.decodeInput(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        ScopeResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
