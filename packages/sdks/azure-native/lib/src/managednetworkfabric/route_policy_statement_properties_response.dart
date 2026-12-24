// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'statement_action_properties_response.dart';
import 'statement_condition_properties_response.dart';

/// Route Policy Statement properties.
class const RoutePolicyStatementPropertiesResponse({
  /// Route policy action properties.
  required final pulumi.Input<StatementActionPropertiesResponse> action,

  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Route policy condition properties.
  required final pulumi.Input<StatementConditionPropertiesResponse> condition,

  /// Sequence to insert to/delete from existing route.
  required final pulumi.Input<double> sequenceNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            StatementActionPropertiesResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'annotation': ?annotation,
      'condition':
          pulumi.Input.mapInputValue<
            StatementConditionPropertiesResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'sequenceNumber': sequenceNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        StatementActionPropertiesResponse.fromMap,
      ),
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        StatementConditionPropertiesResponse.fromMap,
      ),
      sequenceNumber: pulumi.decodeInput(
        map['sequenceNumber'],
        pulumi.decodeNumber,
      ),
    );
  }
}
