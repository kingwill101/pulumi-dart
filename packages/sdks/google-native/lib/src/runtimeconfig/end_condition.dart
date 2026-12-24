// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cardinality.dart';

/// The condition that a Waiter resource is waiting for.
class const EndCondition({
  /// The cardinality of the `EndCondition`.
  final pulumi.Input<Cardinality?>? cardinality,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cardinality':
          ?pulumi.Input.mapOptionalInputValue<
            Cardinality,
            Map<String, dynamic>
          >(cardinality, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cardinality: pulumi.decodeOptionalObjectInput(
        map['cardinality'],
        Cardinality.fromMap,
      ),
    );
  }
}
