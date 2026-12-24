// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'solution_response.dart';

/// Mapping of installed solutions.
class const InstalledSolutionMapResponse({
  /// The key representing the installed solution.
  required final pulumi.Input<String> key,

  /// The installed solution value.
  required final pulumi.Input<SolutionResponse> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'value':
          pulumi.Input.mapInputValue<SolutionResponse, Map<String, dynamic>>(
            value,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(map['value'], SolutionResponse.fromMap),
    );
  }
}
