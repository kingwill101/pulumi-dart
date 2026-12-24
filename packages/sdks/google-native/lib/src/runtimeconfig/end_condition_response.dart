// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cardinality_response.dart';

/// The condition that a Waiter resource is waiting for.
class const EndConditionResponse({
  /// The cardinality of the `EndCondition`.
  required final pulumi.Input<CardinalityResponse> cardinality,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cardinality':
          pulumi.Input.mapInputValue<CardinalityResponse, Map<String, dynamic>>(
            cardinality,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cardinality: pulumi.decodeObjectInput(
        map['cardinality'],
        CardinalityResponse.fromMap,
      ),
    );
  }
}
