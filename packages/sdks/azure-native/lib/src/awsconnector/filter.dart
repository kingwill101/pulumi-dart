// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition.dart';

/// Definition of Filter
class const Filter({
  /// How to handle logs that satisfy the filter's conditions and requirement.
  final pulumi.Input<dynamic>? behavior,

  /// Match conditions for the filter.
  final pulumi.Input<List<Condition>?>? conditions,

  /// Property contains
  final pulumi.Input<List<String>?>? contains,

  /// Property eq
  final pulumi.Input<List<String>?>? eq,

  /// Property exists
  final pulumi.Input<bool?>? exists,

  /// Property neq
  final pulumi.Input<List<String>?>? neq,

  /// Property property
  final pulumi.Input<String?>? property,

  /// Logic to apply to the filtering conditions. You can specify that, in order to satisfy the filter, a log must match all conditions or must match at least one condition.
  final pulumi.Input<dynamic>? requirement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': ?behavior,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Condition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) => pulumi.Input.encodeList<Condition, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'contains': ?contains,
      'eq': ?eq,
      'exists': ?exists,
      'neq': ?neq,
      'property': ?property,
      'requirement': ?requirement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeOptionalInput(map['behavior'], (value) => value),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, Condition.fromMap),
      ),
      contains: pulumi.decodeOptionalInput(
        map['contains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      eq: pulumi.decodeOptionalInput(
        map['eq'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exists: pulumi.decodeOptionalInput(map['exists'], pulumi.decodeBool),
      neq: pulumi.decodeOptionalInput(
        map['neq'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      property: pulumi.decodeOptionalInput(
        map['property'],
        pulumi.decodeString,
      ),
      requirement: pulumi.decodeOptionalInput(
        map['requirement'],
        (value) => value,
      ),
    );
  }
}
