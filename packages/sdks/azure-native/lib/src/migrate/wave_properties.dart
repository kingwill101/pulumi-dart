// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arg.dart';

/// Migration Wave Properties class.
class const WaveProperties({
  /// ARG query and other details to create workloads within a wave
  required final pulumi.Input<Arg> arg,

  /// Description of the wave.
  final pulumi.Input<String?>? description,

  /// Display Name of the wave.
  required final pulumi.Input<String> displayName,

  /// Planned completion date of the wave.
  final pulumi.Input<String?>? plannedCompletionDate,

  /// Planned start date of the wave.
  required final pulumi.Input<String> plannedStartDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arg': pulumi.Input.mapInputValue<Arg, Map<String, dynamic>>(
        arg,
        (value) => value.toMap(),
      ),
      'description': ?description,
      'displayName': displayName,
      'plannedCompletionDate': ?plannedCompletionDate,
      'plannedStartDate': plannedStartDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arg: pulumi.decodeObjectInput(map['arg'], Arg.fromMap),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      plannedCompletionDate: pulumi.decodeOptionalInput(
        map['plannedCompletionDate'],
        pulumi.decodeString,
      ),
      plannedStartDate: pulumi.decodeInput(
        map['plannedStartDate'],
        pulumi.decodeString,
      ),
    );
  }
}
