// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'statement_action_properties.dart';
import 'statement_condition_properties.dart';

/// Route Policy Statement properties.
class const RoutePolicyStatementProperties({
  /// Route policy action properties.
  required final pulumi.Input<StatementActionProperties> action,

  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Route policy condition properties.
  required final pulumi.Input<StatementConditionProperties> condition,

  /// Sequence to insert to/delete from existing route.
  required final pulumi.Input<double> sequenceNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            StatementActionProperties,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'annotation': ?annotation,
      'condition':
          pulumi.Input.mapInputValue<
            StatementConditionProperties,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'sequenceNumber': sequenceNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        StatementActionProperties.fromMap,
      ),
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        StatementConditionProperties.fromMap,
      ),
      sequenceNumber: pulumi.decodeInput(
        map['sequenceNumber'],
        pulumi.decodeNumber,
      ),
    );
  }
}
