// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditions_response.dart';
import 'scope_response.dart';
import 'suppression_config_response.dart';

/// Action rule with suppression configuration
class const SuppressionResponse({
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

  /// suppression configuration for the action rule
  required final pulumi.Input<SuppressionConfigResponse> suppressionConfig,

  /// Indicates type of action rule
  /// Expected value is 'Suppression'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'suppressionConfig':
          pulumi.Input.mapInputValue<
            SuppressionConfigResponse,
            Map<String, dynamic>
          >(suppressionConfig, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      suppressionConfig: pulumi.decodeObjectInput(
        map['suppressionConfig'],
        SuppressionConfigResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
