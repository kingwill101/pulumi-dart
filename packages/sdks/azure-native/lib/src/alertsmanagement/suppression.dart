// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditions.dart';
import 'scope.dart';
import 'suppression_config.dart';

/// Action rule with suppression configuration
class const Suppression({
  /// conditions on which alerts will be filtered
  final pulumi.Input<Conditions?>? conditions,

  /// Description of action rule
  final pulumi.Input<String?>? description,

  /// scope on which action rule will apply
  final pulumi.Input<Scope?>? scope,

  /// Indicates if the given action rule is enabled or disabled
  final pulumi.Input<dynamic>? status,

  /// suppression configuration for the action rule
  required final pulumi.Input<SuppressionConfig> suppressionConfig,

  /// Indicates type of action rule
  /// Expected value is 'Suppression'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<Conditions, Map<String, dynamic>>(
            conditions,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'scope': ?pulumi.Input.mapOptionalInputValue<Scope, Map<String, dynamic>>(
        scope,
        (value) => value.toMap(),
      ),
      'status': ?status,
      'suppressionConfig':
          pulumi.Input.mapInputValue<SuppressionConfig, Map<String, dynamic>>(
            suppressionConfig,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalObjectInput(
        map['conditions'],
        Conditions.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(map['scope'], Scope.fromMap),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      suppressionConfig: pulumi.decodeObjectInput(
        map['suppressionConfig'],
        SuppressionConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
