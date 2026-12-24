// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Filter
class const FilterResponse({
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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contains': ?contains,
      'eq': ?eq,
      'exists': ?exists,
      'neq': ?neq,
      'property': ?property,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}
