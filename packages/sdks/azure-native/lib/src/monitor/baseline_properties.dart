// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'baseline.dart';

/// Defines the properties of a baseline.
class const BaselineProperties({
  /// Defines the baseline target, which is compared against the SLI value to determine compliance.
  required final pulumi.Input<Baseline> baseline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseline': pulumi.Input.mapInputValue<Baseline, Map<String, dynamic>>(
        baseline,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseline: pulumi.decodeObjectInput(map['baseline'], Baseline.fromMap),
    );
  }
}
